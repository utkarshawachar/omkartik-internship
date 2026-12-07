# Day 08: Cohort Retention & Funnel Conversion Analysis in SQL

## Overview
This project analyzes user retention across monthly signup cohorts (Day-0/Month-0 through Month-6) and evaluates multi-step conversion rates to locate the biggest funnel leak.

## Files
- `schema_and_seed.sql` — Creates `users` and `events` tables and populates sample data.
- `cohort_retention.sql` — Computes cohort sizes and retention percentages from Month 0 to Month 6 using CTEs, date truncation, and conditional aggregation.
- `funnel_conversion.sql` — Computes stage-by-stage funnel conversion, drop-offs, and identifies the largest user leak.

## How to Run Locally (DuckDB CLI)
```bash
duckdb retention_funnel.db < schema_and_seed.sql
duckdb retention_funnel.db < cohort_retention.sql
duckdb retention_funnel.db < funnel_conversion.sql