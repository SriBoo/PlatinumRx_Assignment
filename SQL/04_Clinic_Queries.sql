-- ==============================
-- 04_Clinic_Queries.sql
-- ==============================


-- =========================================
-- Q1: Revenue from each sales channel in a given year (2021)
-- =========================================

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;


-- =========================================
-- Q2: Top 10 most valuable customers for a given year (2021)
-- =========================================

SELECT 
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c 
    ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- =========================================
-- Q3: Month-wise revenue, expense, profit, status (2021)
-- =========================================

SELECT 
    DATE_FORMAT(cs.datetime, '%Y-%m') AS year_month,
    SUM(cs.amount) AS total_revenue,
    IFNULL((
        SELECT SUM(e.amount)
        FROM expenses e
        WHERE DATE_FORMAT(e.datetime, '%Y-%m') = DATE_FORMAT(cs.datetime, '%Y-%m')
    ), 0) AS total_expense,
    SUM(cs.amount) - IFNULL((
        SELECT SUM(e.amount)
        FROM expenses e
        WHERE DATE_FORMAT(e.datetime, '%Y-%m') = DATE_FORMAT(cs.datetime, '%Y-%m')
    ), 0) AS profit,
    CASE 
        WHEN SUM(cs.amount) - IFNULL((
            SELECT SUM(e.amount)
            FROM expenses e
            WHERE DATE_FORMAT(e.datetime, '%Y-%m') = DATE_FORMAT(cs.datetime, '%Y-%m')
        ), 0) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM clinic_sales cs
WHERE YEAR(cs.datetime) = 2021
GROUP BY year_month;


-- =========================================
-- Q4: For each city, most profitable clinic for a given month (2021-09)
-- =========================================

SELECT 
    c.city,
    c.cid,
    c.clinic_name,
    SUM(cs.amount) AS revenue
FROM clinic_sales cs
JOIN clinics c 
    ON cs.cid = c.cid
WHERE cs.datetime >= '2021-09-01'
  AND cs.datetime <  '2021-10-01'
GROUP BY c.city, c.cid, c.clinic_name
ORDER BY revenue DESC;


-- =========================================
-- Q5: For each state, second least profitable clinic for a given month (2021-09)
-- =========================================

SELECT 
    c.state,
    c.cid,
    c.clinic_name,
    SUM(cs.amount) AS revenue
FROM clinic_sales cs
JOIN clinics c 
    ON cs.cid = c.cid
WHERE cs.datetime >= '2021-09-01'
  AND cs.datetime <  '2021-10-01'
GROUP BY c.state, c.cid, c.clinic_name
ORDER BY revenue ASC
LIMIT 2,1;   -- second least
