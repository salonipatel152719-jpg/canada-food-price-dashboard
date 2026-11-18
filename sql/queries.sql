-- 1. Average price by product and province (latest month)
SELECT product, geo, price
FROM avg_prices
WHERE date = (SELECT MAX(date) FROM avg_prices)
  AND geo != 'Canada'
ORDER BY product, price DESC;

-- 2. Cheapest and most expensive province per product (latest month)
WITH latest AS (
    SELECT product, geo, price
    FROM avg_prices
    WHERE date = (SELECT MAX(date) FROM avg_prices) AND geo != 'Canada'
),
ranked AS (
    SELECT product, geo, price,
           ROW_NUMBER() OVER (PARTITION BY product ORDER BY price DESC) AS high_rank,
           ROW_NUMBER() OVER (PARTITION BY product ORDER BY price ASC) AS low_rank
    FROM latest
)
SELECT product, geo, price,
       CASE WHEN high_rank = 1 THEN 'Most expensive' ELSE 'Cheapest' END AS type
FROM ranked
WHERE high_rank = 1 OR low_rank = 1
ORDER BY product, type;

-- 3. Food inflation (12-month change in food CPI) by province and month
SELECT date, geo, cpi,
       ROUND((cpi / LAG(cpi, 12) OVER (PARTITION BY geo ORDER BY date) - 1) * 100, 1) AS yoy_pct
FROM cpi
WHERE category = 'Food'
ORDER BY geo, date;

-- 4. Latest food inflation ranked by province
WITH yoy AS (
    SELECT date, geo,
           ROUND((cpi / LAG(cpi, 12) OVER (PARTITION BY geo ORDER BY date) - 1) * 100, 1) AS yoy_pct
    FROM cpi
    WHERE category = 'Food'
)
SELECT geo, yoy_pct
FROM yoy
WHERE date = (SELECT MAX(date) FROM cpi) AND geo != 'Canada'
ORDER BY yoy_pct DESC;

-- 5. Food vs all-items inflation gap for Canada by month
WITH yoy AS (
    SELECT date, category,
           (cpi / LAG(cpi, 12) OVER (PARTITION BY category ORDER BY date) - 1) * 100 AS yoy_pct
    FROM cpi
    WHERE geo = 'Canada' AND category IN ('All-items', 'Food')
)
SELECT f.date,
       ROUND(f.yoy_pct, 1) AS food_yoy,
       ROUND(a.yoy_pct, 1) AS all_items_yoy,
       ROUND(f.yoy_pct - a.yoy_pct, 1) AS gap
FROM yoy f
JOIN yoy a ON f.date = a.date AND f.category = 'Food' AND a.category = 'All-items'
WHERE f.yoy_pct IS NOT NULL
ORDER BY f.date;

-- 6. Price level change by category since January 2019 (Canada)
SELECT category,
       ROUND((MAX(CASE WHEN date = (SELECT MAX(date) FROM cpi) THEN cpi END) /
              MAX(CASE WHEN date = '2019-01-01' THEN cpi END) - 1) * 100, 1) AS pct_change_since_2019
FROM cpi
WHERE geo = 'Canada'
GROUP BY category
ORDER BY pct_change_since_2019 DESC;