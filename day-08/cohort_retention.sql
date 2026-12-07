WITH user_cohorts AS (
    SELECT
        user_id,
        signup_date,
        DATE_TRUNC('month', signup_date)::DATE AS cohort_month
    FROM users
),
user_activity_months AS (
    SELECT DISTINCT
        uc.user_id,
        uc.cohort_month,
        DATE_TRUNC('month', e.event_timestamp)::DATE AS activity_month
    FROM user_cohorts uc
    JOIN events e
        ON uc.user_id = e.user_id
    WHERE e.event_timestamp::DATE >= uc.signup_date
),
cohort_offsets AS (
    SELECT
        cohort_month,
        user_id,
        (
            (EXTRACT(YEAR FROM activity_month) - EXTRACT(YEAR FROM cohort_month)) * 12
            + (EXTRACT(MONTH FROM activity_month) - EXTRACT(MONTH FROM cohort_month))
        ) AS month_number
    FROM user_activity_months
),
cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT user_id) AS cohort_size
    FROM user_cohorts
    GROUP BY cohort_month
),
retention_counts AS (
    SELECT
        co.cohort_month,
        cs.cohort_size,
        co.month_number,
        COUNT(DISTINCT co.user_id) AS active_users
    FROM cohort_offsets co
    JOIN cohort_sizes cs
        ON co.cohort_month = cs.cohort_month
    WHERE co.month_number BETWEEN 0 AND 6
    GROUP BY co.cohort_month, cs.cohort_size, co.month_number
)
SELECT
    cohort_month,
    cohort_size,
    ROUND(100.0 * MAX(CASE WHEN month_number = 0 THEN active_users ELSE 0 END) / cohort_size, 1) AS Day_0_M0_pct,
    ROUND(100.0 * MAX(CASE WHEN month_number = 1 THEN active_users ELSE 0 END) / cohort_size, 1) AS Month_1_pct,
    ROUND(100.0 * MAX(CASE WHEN month_number = 2 THEN active_users ELSE 0 END) / cohort_size, 1) AS Month_2_pct,
    ROUND(100.0 * MAX(CASE WHEN month_number = 3 THEN active_users ELSE 0 END) / cohort_size, 1) AS Month_3_pct,
    ROUND(100.0 * MAX(CASE WHEN month_number = 4 THEN active_users ELSE 0 END) / cohort_size, 1) AS Month_4_pct,
    ROUND(100.0 * MAX(CASE WHEN month_number = 5 THEN active_users ELSE 0 END) / cohort_size, 1) AS Month_5_pct,
    ROUND(100.0 * MAX(CASE WHEN month_number = 6 THEN active_users ELSE 0 END) / cohort_size, 1) AS Month_6_pct
FROM retention_counts
GROUP BY cohort_month, cohort_size
ORDER BY cohort_month;