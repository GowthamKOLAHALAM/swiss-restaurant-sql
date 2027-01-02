# Swiss restaurants: demand vs revenue (SQL starter)

Question: hotel overnight stays in Switzerland are rising, yet restaurant revenue is falling. What does the public data show?

Every row in the database names its public source. Forecasts and actuals are kept in separate rows.

## What is here
- `01_schema_and_data.sql`: two tables with every row sourced (valindex.ch, kmu.admin.ch, stnet.ch).
- `02_analysis_queries.sql`: four queries (window function, self-join, data checks).
- `03_more_data.sql`: hotel overnight stays and restaurant price inflation, each row sourced (added 28 Dec 2026).
- `04_more_queries.sql`: three more queries, including a price-adjusted revenue check and a data-conflict check.

## Run it
    sqlite3 swiss.db < 01_schema_and_data.sql
    sqlite3 swiss.db < 02_analysis_queries.sql
    sqlite3 swiss.db < 03_more_data.sql
    sqlite3 swiss.db < 04_more_queries.sql

## What it shows so far
- Restaurant revenue change vs last year worsened from -0.3% (Q4 2025) to -3.7% (Q1 2026) and -4.5% (Q2 2026, provisional).
- Winter 2026-27 overnight stays are forecast +0.9%; summer 2026 was -0.8%.
- India's budgeted 2026 overnights are 9.6% above its 2025 actual (743,549 vs 678,447).
- Price-adjusted, restaurant revenue fell more than the headline: about -1.3% in Q4 2025, -3.9% in Q1 2026 and -4.8% in Q2 2026 (Q2 uses April prices only).
- Hotel demand is rising (+2.6% in 2025, +1.1% in winter 2025/26), so fewer visitors is unlikely to be the only explanation; this data cannot separate the causes.
- Two sources give different 2025 growth for Vaud (+5.8% canton, +4.7% tourist region). The project keeps both rows and a query that flags the conflict.

## Limits (read before quoting)
- The price series covers restaurants and accommodation together, not restaurants alone, and comes from a data aggregator. Replace it with the official FSO restaurant series before relying on it.
- Revenue and price series come from different sources and quarters are matched by calendar quarter. This is an approximation, not an official real-revenue figure.
- Revenue figures come from valindex.ch. I have not checked how the index is built, so treat them as indicative, not official.
- Only a handful of data points; this is a starter, not a finished analysis.
- No restaurant-level or town-level data yet.

## Next
1. Add monthly overnight stays by region for 2023-2026.
2. Add an official restaurant price index to separate price from volume.
3. Build a 3-page Power BI report from the same tables.

## Review project (added 30 Dec 2026)

SQL project built from public Google Maps reviews of six Vevey-area restaurants (counts only, codes R1 to R6): see [README_review_project.md](README_review_project.md). Files: `10_schema_and_data.sql`, `20_views.sql`, `30_queries.sql`. Not a survey; read the limits in that file before using any number.
