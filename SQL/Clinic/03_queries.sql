-- Clinic System Queries

-- Q1: Revenue by each sales channel in a given year (2021)
-- SUM(amount)
SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- Q2: Top 10 most valuable customers
-- Order by total amount DESC
SELECT c.uid, c.name, SUM(cs.amount) AS total_amount
FROM customer c
JOIN clinic_sales cs ON c.uid = cs.uid
GROUP BY c.uid, c.name
ORDER BY total_amount DESC
LIMIT 10;

-- Q3: Monthly revenue, expense, profit and status
-- profit = revenue - expense, status = 'Profit' or 'Loss'
WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%Y-%m', datetime)
),
monthly_expenses AS (
    SELECT
        strftime('%Y-%m', datetime) AS month,
        SUM(amount) AS expenses
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%Y-%m', datetime)
),
all_months AS (
    SELECT month FROM monthly_revenue
    UNION
    SELECT month FROM monthly_expenses
)
SELECT
    m.month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expenses, 0) AS expenses,
    COALESCE(r.revenue, 0) - COALESCE(e.expenses, 0) AS profit,
    CASE WHEN COALESCE(r.revenue, 0) - COALESCE(e.expenses, 0) >= 0 THEN 'Profit' ELSE 'Loss' END AS status
FROM all_months m
LEFT JOIN monthly_revenue r ON m.month = r.month
LEFT JOIN monthly_expenses e ON m.month = e.month
ORDER BY m.month;

-- Q4: Most profitable clinic per city per month
-- Use ROW_NUMBER partitioned by month and city
WITH monthly_sales AS (
    SELECT
        cl.cid,
        cl.city,
        cl.clinic_name,
        strftime('%Y-%m', cs.datetime) AS month,
        SUM(cs.amount) AS revenue
    FROM clinics cl
    JOIN clinic_sales cs ON cl.cid = cs.cid
    WHERE strftime('%Y', cs.datetime) = '2021'
    GROUP BY cl.cid, cl.city, cl.clinic_name, strftime('%Y-%m', cs.datetime)
),
monthly_expenses AS (
    SELECT
        cl.cid,
        cl.city,
        cl.clinic_name,
        strftime('%Y-%m', e.datetime) AS month,
        SUM(e.amount) AS expenses
    FROM clinics cl
    JOIN expenses e ON cl.cid = e.cid
    WHERE strftime('%Y', e.datetime) = '2021'
    GROUP BY cl.cid, cl.city, cl.clinic_name, strftime('%Y-%m', e.datetime)
),
monthly_profit AS (
    SELECT
        month,
        city,
        clinic_name,
        SUM(revenue) AS revenue,
        SUM(expenses) AS expenses,
        SUM(revenue) - SUM(expenses) AS profit
    FROM (
        SELECT month, city, clinic_name, revenue, 0 AS expenses
        FROM monthly_sales
        UNION ALL
        SELECT month, city, clinic_name, 0 AS revenue, expenses
        FROM monthly_expenses
    )
    GROUP BY month, city, clinic_name
),
ranked_clinics AS (
    SELECT
        month,
        city,
        clinic_name,
        profit,
        ROW_NUMBER() OVER (PARTITION BY month, city ORDER BY profit DESC, clinic_name) AS rn
    FROM monthly_profit
)
SELECT month, city, clinic_name, profit
FROM ranked_clinics
WHERE rn = 1
ORDER BY month, city;

-- Q5: Second least profitable clinic per state per month
-- Use ROW_NUMBER partitioned by month and state
WITH monthly_sales AS (
    SELECT
        cl.cid,
        cl.state,
        cl.clinic_name,
        strftime('%Y-%m', cs.datetime) AS month,
        SUM(cs.amount) AS revenue
    FROM clinics cl
    JOIN clinic_sales cs ON cl.cid = cs.cid
    WHERE strftime('%Y', cs.datetime) = '2021'
    GROUP BY cl.cid, cl.state, cl.clinic_name, strftime('%Y-%m', cs.datetime)
),
monthly_expenses AS (
    SELECT
        cl.cid,
        cl.state,
        cl.clinic_name,
        strftime('%Y-%m', e.datetime) AS month,
        SUM(e.amount) AS expenses
    FROM clinics cl
    JOIN expenses e ON cl.cid = e.cid
    WHERE strftime('%Y', e.datetime) = '2021'
    GROUP BY cl.cid, cl.state, cl.clinic_name, strftime('%Y-%m', e.datetime)
),
monthly_profit AS (
    SELECT
        month,
        state,
        clinic_name,
        SUM(revenue) AS revenue,
        SUM(expenses) AS expenses,
        SUM(revenue) - SUM(expenses) AS profit
    FROM (
        SELECT month, state, clinic_name, revenue, 0 AS expenses
        FROM monthly_sales
        UNION ALL
        SELECT month, state, clinic_name, 0 AS revenue, expenses
        FROM monthly_expenses
    )
    GROUP BY month, state, clinic_name
),
ranked_clinics AS (
    SELECT
        month,
        state,
        clinic_name,
        profit,
        ROW_NUMBER() OVER (PARTITION BY month, state ORDER BY profit ASC, clinic_name) AS rn
    FROM monthly_profit
)
SELECT month, state, clinic_name, profit
FROM ranked_clinics
WHERE rn = 2
ORDER BY month, state;