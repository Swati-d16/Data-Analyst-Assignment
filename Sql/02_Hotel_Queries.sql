
-- 1️. For every user, get `user_id` and last booked `room_no`**


SELECT u.user_id,
       b.room_no
FROM users u
LEFT JOIN bookings b 
       ON b.user_id = u.user_id
WHERE b.booking_date = (
        SELECT MAX(b2.booking_date)
        FROM bookings b2
        WHERE b2.user_id = u.user_id
      );



-- 2️ Get `booking_id` and total billing amount of every booking created in November 2021**

Total billing amount = SUM(item_quantity × item_rate)


SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE b.booking_date BETWEEN '2021-11-01' AND '2021-11-30 23:59:59'
GROUP BY bc.booking_id;



-- 3️ Get `bill_id` and bill amount of all bills in Oct-2021 with amount > 1000**


SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date BETWEEN '2021-10-01' AND '2021-10-31 23:59:59'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;



-- 4️ Determine the most ordered and least ordered item of each month of 2021**

### Step 1: Monthly order quantities


WITH monthly_items AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY DATE_TRUNC('month', bc.bill_date), bc.item_id
),
ranked AS (
    SELECT 
        mi.*,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rn_max,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rn_min
    FROM monthly_items mi
)
SELECT 
    month,
    item_id AS most_ordered_item
FROM ranked
WHERE rn_max = 1

UNION ALL

SELECT 
    month,
    item_id AS least_ordered_item
FROM ranked
WHERE rn_min = 1;


--- 5️ Find customers with the 2nd highest bill value of each month of 2021**

WITH monthly_bills AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        b.user_id,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings b ON bc.booking_id = b.booking_id
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY DATE_TRUNC('month', bc.bill_date), b.user_id, bc.bill_id
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS bill_rank
    FROM monthly_bills
)
SELECT month, user_id, bill_id, bill_amount
FROM ranked
WHERE bill_rank = 2;



