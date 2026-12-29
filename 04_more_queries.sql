-- Q5. Revenue change after removing price changes (rough, read the caveats in the README).
WITH q AS (
  SELECT substr(month,1,4)||'-Q'||((CAST(substr(month,6,2) AS INTEGER)+2)/3) AS period,
         AVG(yoy_pct) AS avg_price_pct, COUNT(*) AS months_covered
  FROM price_inflation GROUP BY 1)
SELECT r.period, r.yoy_change_pct AS revenue_pct,
       ROUND(q.avg_price_pct,2) AS price_pct, q.months_covered,
       ROUND(((1+r.yoy_change_pct/100.0)/(1+q.avg_price_pct/100.0)-1)*100,2) AS approx_real_pct
FROM restaurant_revenue_index r JOIN q ON q.period=r.period ORDER BY r.period;

-- Q6. Hotel demand changes in percent, newest first.
SELECT period, area, metric, value FROM hotel_overnights WHERE unit='percent' ORDER BY period DESC, area;

-- Q7. Data-quality check: same area and metric reported twice with different values.
SELECT period, metric, COUNT(DISTINCT value) AS different_values, GROUP_CONCAT(area,' | ') AS areas
FROM hotel_overnights WHERE area LIKE 'Vaud%' AND metric='Change vs 2024' GROUP BY period, metric HAVING different_values>1;
