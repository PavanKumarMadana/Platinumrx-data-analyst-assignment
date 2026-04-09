-- Hotel System Queries

-- Q1: Get user_id and last booked room_no for each user (latest booking_date)
SELECT user_id, room_no
FROM (
    SELECT
        b.user_id,
        b.room_no,
        ROW_NUMBER() OVER (
            PARTITION BY b.user_id
            ORDER BY b.booking_date DESC, b.booking_id DESC
        ) AS rn
    FROM bookings b
) t
WHERE rn = 1;

-- Q2: Get booking_id and total billing amount for bookings in November 2021
-- total = item_quantity * item_rate
SELECT bc.booking_id, SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', b.booking_date) = '2021' AND strftime('%m', b.booking_date) = '11'
GROUP BY bc.booking_id;

-- Q3: Get bill_id and total bill amount > 1000 in October 2021 (Use HAVING)
SELECT bc.bill_id, SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021' AND strftime('%m', bc.bill_date) = '10'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- Q4: Find most and least ordered item for each month in 2021
-- Use GROUP BY month and item, Use window functions
WITH monthly_orders AS (
    SELECT
        strftime('%Y-%m', bc.bill_date) AS month,
        bc.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%Y-%m', bc.bill_date), bc.item_id, i.item_name
),
ranked_items AS (
    SELECT
        month,
        item_name,
        total_quantity,
        ROW_NUMBER() OVER (PARTITION BY month ORDER BY total_quantity DESC, item_name) AS most_rank,
        ROW_NUMBER() OVER (PARTITION BY month ORDER BY total_quantity ASC, item_name) AS least_rank
    FROM monthly_orders
)
SELECT month, item_name, total_quantity,
       CASE WHEN most_rank = 1 THEN 'Most Ordered'
            WHEN least_rank = 1 THEN 'Least Ordered' END AS status
FROM ranked_items
WHERE most_rank = 1 OR least_rank = 1
ORDER BY month, status;

-- Q5: Find customers with second highest bill for each month in 2021
-- Use window function (DENSE_RANK)
WITH monthly_bills AS (
    SELECT
        strftime('%Y-%m', bc.bill_date) AS month,
        u.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%Y-%m', bc.bill_date), u.user_id, u.name
),
ranked_bills AS (
    SELECT
        month,
        user_id,
        name,
        total_bill,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS bill_rank
    FROM monthly_bills
)
SELECT month, user_id, name, total_bill
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY month;