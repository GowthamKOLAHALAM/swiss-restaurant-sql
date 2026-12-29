-- Q1. How much worse did restaurant revenue get after Q4 2025?
SELECT period, yoy_change_pct,
       yoy_change_pct - LAG(yoy_change_pct) OVER (ORDER BY period) AS change_vs_prior_quarter,
       CASE WHEN is_provisional = 1 THEN 'provisional' ELSE 'final' END AS status
FROM restaurant_revenue_index
ORDER BY period;

-- Q2. Which tourism signals point up and which point down? (forecasts kept separate)
SELECT kind, indicator, period, value, unit
FROM tourism_indicator
WHERE unit = 'percent'
ORDER BY kind, value DESC;

-- Q3. India's planned growth: budget 2026 against actual 2025.
SELECT ROUND(100.0 * (b.value - a.value) / a.value, 1) AS planned_growth_pct
FROM tourism_indicator a
JOIN tourism_indicator b
  ON b.indicator = 'Overnight stays from India, budget' AND b.period = '2026'
WHERE a.indicator = 'Overnight stays from India' AND a.period = '2025';

-- Q4. Data check: every row has a source and no duplicate periods.
SELECT 'missing source' AS check_name, COUNT(*) AS bad_rows FROM restaurant_revenue_index WHERE source = '' OR source IS NULL
UNION ALL
SELECT 'duplicate periods', COUNT(*) - COUNT(DISTINCT period) FROM restaurant_revenue_index;
