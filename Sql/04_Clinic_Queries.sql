--- 1️ Find the revenue from each sales channel in a given year

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY sales_channel;


--- 2️  Find the top 10 most valuable customers for a given year**

(Value = total sales amount)

SELECT 
    c.uid,
    cu.name,
    SUM(c.amount) AS total_value
FROM clinic_sales c
JOIN customer cu ON c.uid = cu.uid
WHERE EXTRACT(YEAR FROM c.datetime) = 2021
GROUP BY c.uid, cu.name
ORDER BY total_value DESC
LIMIT 10;


--- #3  Month-wise revenue, expenses, profit, status for a given year

Revenue = sum of clinic_sales
Expenses = sum of expenses
Profit = revenue − expense
Status = profitable / not-profitable

WITH revenue AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY DATE_TRUNC('month', datetime)
),
expense AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY DATE_TRUNC('month', datetime)
)
SELECT 
    r.month,
    r.total_revenue,
    e.total_expense,
    (r.total_revenue - e.total_expense) AS profit,
    CASE 
        WHEN (r.total_revenue - e.total_expense) > 0 
        THEN 'Profitable'
        ELSE 'Not-Profitable'
    END AS status
FROM revenue r
LEFT JOIN expense e ON r.month = e.month
ORDER BY r.month;


--- 4️ For each city, find the most profitable clinic for a given month

Profit = clinic revenue − clinic expenses


WITH revenue AS (
    SELECT 
        cid,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE DATE_TRUNC('month', datetime) = DATE '2021-09-01'
    GROUP BY cid
),
expense AS (
    SELECT 
        cid,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE DATE_TRUNC('month', datetime) = DATE '2021-09-01'
    GROUP BY cid
),
profit AS (
    SELECT 
        c.cid,
        c.city,
        (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) AS profit
    FROM clinics c
    LEFT JOIN revenue r ON c.cid = r.cid
    LEFT JOIN expense e ON c.cid = e.cid
)
SELECT city, cid, profit
FROM (
    SELECT 
        city,
        cid,
        profit,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rn
    FROM profit
) t
WHERE rn = 1;


--- 5️  For each state find the second least profitable clinic for a given month


WITH revenue AS (
    SELECT 
        cid,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE DATE_TRUNC('month', datetime) = DATE '2021-09-01'
    GROUP BY cid
),
expense AS (
    SELECT 
        cid,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE DATE_TRUNC('month', datetime) = DATE '2021-09-01'
    GROUP BY cid
),
profit AS (
    SELECT 
        c.cid,
        c.state,
        (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) AS profit
    FROM clinics c
    LEFT JOIN revenue r ON c.cid = r.cid
    LEFT JOIN expense e ON c.cid = e.cid
),
ranked AS (
    SELECT 
        state,
        cid,
        profit,
        DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rn
    FROM profit
)
SELECT state, cid, profit
FROM ranked
WHERE rn = 2;


