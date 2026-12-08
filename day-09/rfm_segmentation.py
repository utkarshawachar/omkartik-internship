from pathlib import Path
import duckdb
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent
SQL_PATH = BASE_DIR / "rfm_segmentation.sql"
SUMMARY_CSV = BASE_DIR / "rfm_segment_summary.csv"

CAMPAIGNS = {
    "Champions": "VIP early access, loyalty rewards, referral bonuses",
    "Loyal": "Bundle offers, tier upgrades, bonus points on repeat orders",
    "At-Risk": "Personalized win-back email/WhatsApp + limited-time discount",
    "Hibernating": "Low-cost re-engagement nudge or preference check-in",
}


def assign_segment(row: pd.Series) -> str:
    r, f, m = row["r_score"], row["f_score"], row["m_score"]
    if r >= 4 and f >= 4 and m >= 4:
        return "Champions"
    if f >= 3 and m >= 3:
        return "Loyal"
    if r <= 2 and (f >= 3 or m >= 3):
        return "At-Risk"
    return "Hibernating"


def main() -> None:
    con = duckdb.connect()
    con.execute(
        """
        CREATE TABLE orders (
            order_id INT,
            customer_id VARCHAR,
            customer_name VARCHAR,
            order_date DATE,
            amount DOUBLE
        );
        INSERT INTO orders VALUES
            (101, 'C01', 'Aarav Kulkarni', DATE '2026-11-28', 4800),
            (102, 'C01', 'Aarav Kulkarni', DATE '2026-11-10', 3600),
            (103, 'C01', 'Aarav Kulkarni', DATE '2026-10-15', 5200),
            (104, 'C02', 'Sneha Deshmukh', DATE '2026-11-20', 2900),
            (105, 'C02', 'Sneha Deshmukh', DATE '2026-10-05', 3100),
            (106, 'C03', 'Rohan Joshi', DATE '2026-07-12', 4500),
            (107, 'C03', 'Rohan Joshi', DATE '2026-06-01', 4200),
            (108, 'C04', 'Priya Pawar', DATE '2026-03-18', 950),
            (109, 'C05', 'Vikram Patil', DATE '2026-11-25', 6400),
            (110, 'C05', 'Vikram Patil', DATE '2026-09-22', 5900),
            (111, 'C06', 'Ananya Gokhale', DATE '2026-02-10', 1200),
            (112, 'C07', 'Siddharth More', DATE '2026-08-20', 2400);
        """
    )

    sql_query = SQL_PATH.read_text(encoding="utf-8")
    rfm_df = con.execute(sql_query).df()
    rfm_df["segment"] = rfm_df.apply(assign_segment, axis=1)

    summary_df = (
        rfm_df.groupby("segment", as_index=False)
        .agg(
            customers=("customer_id", "count"),
            avg_recency_days=("recency_days", "mean"),
            avg_frequency=("frequency", "mean"),
            total_revenue=("monetary", "sum"),
            avg_monetary=("monetary", "mean"),
        )
        .sort_values(by="total_revenue", ascending=False)
    )
    summary_df["avg_recency_days"] = summary_df["avg_recency_days"].round(1)
    summary_df["avg_frequency"] = summary_df["avg_frequency"].round(1)
    summary_df["total_revenue"] = summary_df["total_revenue"].round(2)
    summary_df["avg_monetary"] = summary_df["avg_monetary"].round(2)
    summary_df["recommended_campaign"] = summary_df["segment"].map(CAMPAIGNS)

    summary_df.to_csv(SUMMARY_CSV, index=False)

    print("=== CUSTOMER RFM SCORES ===")
    print(rfm_df.to_string(index=False))
    print("\n=== SEGMENT SUMMARY & CAMPAIGNS ===")
    print(summary_df.to_string(index=False))
    print(f"\nExported summary to: {SUMMARY_CSV.name}")


if __name__ == "__main__":
    main()
