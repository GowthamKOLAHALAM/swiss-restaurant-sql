-- 30_queries.sql  Questions the thesis can ask.
-- Q1 Summary per restaurant
SELECT * FROM v_case_summary ORDER BY code;
-- Q2 Top three topics per restaurant (window rank)
SELECT code, theme, share_pct, rank_in_case FROM v_theme_share WHERE rank_in_case<=3 ORDER BY code, rank_in_case;
-- Q3 Does price talk line up with 1-star share? (pattern only, six cases)
SELECT * FROM v_price_vs_onestar ORDER BY price_talk_pct DESC;
-- Q4 Owner reply rate, highest first
SELECT code, owner_reply_pct, owner_replies, loaded FROM v_case_summary ORDER BY owner_reply_pct DESC;
-- Q5 Data checks: must return no FAIL rows
SELECT * FROM v_quality_checks WHERE result<>'ok';
