# Vevey restaurant reviews: SQL project

Order: `10_schema_and_data.sql` -> `20_views.sql` -> `30_queries.sql` (SQLite; other SQL tools need small changes).

- Star schema: dim_case, dim_theme, fact_listing, fact_sample, fact_star, fact_theme, data_note.
- Constraints stop impossible rows (topic count above reviews with text, stars not adding up).
- `v_quality_checks` must return no FAIL rows. Tested: it returns none.
- Window functions: share per case, rank of topics per case.

Data: public Google Maps reviews of six Vevey-area restaurants (codes R1 to R6), accessed 27 Dec 2026. Counts only: no restaurant names, no reviewer names, no review text.

Limits (do not remove): not a survey; newest reviews only, not random; keyword coding with no second coder; six cases; town and owner origin of R4 to R6 unconfirmed; one unverified AI keyword hit in R3; no causal claims.
