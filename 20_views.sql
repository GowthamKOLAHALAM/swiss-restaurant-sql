-- 20_views.sql  Reporting layer. Every figure is computed here, none typed by hand.
CREATE VIEW v_case_summary AS
SELECT c.code, c.cuisine, c.area, l.listing_rating, l.listing_reviews,
       s.loaded, s.with_text, s.owner_replies,
       ROUND(100.0*s.owner_replies/s.loaded,1)                           AS owner_reply_pct,
       ROUND(1.0*SUM(f.star*f.n)/SUM(f.n),2)                             AS sample_mean,
       ROUND(1.0*SUM(f.star*f.n)/SUM(f.n) - l.listing_rating,2)          AS sample_minus_listing,
       ROUND(100.0*SUM(CASE WHEN f.star=5 THEN f.n END)/SUM(f.n),1)      AS five_star_pct,
       ROUND(100.0*SUM(CASE WHEN f.star=1 THEN f.n END)/SUM(f.n),1)      AS one_star_pct
FROM dim_case c JOIN fact_listing l USING(case_id) JOIN fact_sample s USING(case_id) JOIN fact_star f USING(case_id)
GROUP BY c.case_id;

CREATE VIEW v_star_share AS
SELECT c.code, f.star, f.n, ROUND(100.0*f.n/SUM(f.n) OVER (PARTITION BY f.case_id),1) AS share_pct
FROM fact_star f JOIN dim_case c USING(case_id);

CREATE VIEW v_theme_share AS
SELECT c.code, t.label AS theme, ft.n, s.with_text,
       ROUND(100.0*ft.n/s.with_text,1) AS share_pct,
       RANK() OVER (PARTITION BY ft.case_id ORDER BY ft.n DESC) AS rank_in_case
FROM fact_theme ft JOIN dim_case c USING(case_id) JOIN dim_theme t USING(theme_id) JOIN fact_sample s USING(case_id);

-- Price talk (share of written reviews) next to 1-star share (share of all reviews read). Different bases; pattern only.
CREATE VIEW v_price_vs_onestar AS
SELECT p.code, p.share_pct AS price_talk_pct, cs.one_star_pct
FROM v_theme_share p JOIN v_case_summary cs USING(code) WHERE p.theme='Price / value';

-- Every row should be 'ok'. Anything else means the data is wrong.
CREATE VIEW v_quality_checks AS
SELECT c.code, 'stars add up to reviews read' AS check_name,
       CASE WHEN (SELECT SUM(n) FROM fact_star f WHERE f.case_id=c.case_id)=s.loaded THEN 'ok' ELSE 'FAIL' END AS result
FROM dim_case c JOIN fact_sample s USING(case_id)
UNION ALL
SELECT c.code, 'no topic count above reviews with text',
       CASE WHEN (SELECT MAX(n) FROM fact_theme t WHERE t.case_id=c.case_id)<=s.with_text THEN 'ok' ELSE 'FAIL' END
FROM dim_case c JOIN fact_sample s USING(case_id)
UNION ALL
SELECT c.code, 'sample average within 0.5 of Google rating',
       CASE WHEN ABS(cs.sample_minus_listing)<=0.5 THEN 'ok' ELSE 'FAIL' END
FROM dim_case c JOIN v_case_summary cs USING(code);
