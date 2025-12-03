USE platinumrx_assignment;

-- ==============================
-- Q1: Last booked room for each user
-- ==============================

SELECT 
    u.user_id,
    u.name,
    b.room_no AS last_booked_room,
    b.booking_date
FROM users u
JOIN bookings b 
    ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(b2.booking_date)
    FROM bookings b2
    WHERE b2.user_id = u.user_id
);

-- ==============================
-- Q2: Total billing for Nov 2021
-- ==============================

SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc 
    ON b.booking_id = bc.booking_id
JOIN items i 
    ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01'
  AND b.booking_date <  '2021-12-01'
GROUP BY b.booking_id;

-- ==============================
-- Q3: Oct 2021 bills > 1000
-- ==============================

SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date <  '2021-11-01'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- ==============================
-- Q4: Month-wise item quantity (Safe version)
-- ==============================

SELECT 
    DATE_FORMAT(bc.bill_date, '%Y-%m') AS year_month,
    i.item_name,
    SUM(bc.item_quantity) AS total_quantity
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
GROUP BY year_month, i.item_name
ORDER BY year_month, total_quantity DESC;

-- ==============================
-- Q5: Month-wise bill ranking (Safe version)
-- ==============================

SELECT 
    DATE_FORMAT(bc.bill_date, '%Y-%m') AS year_month,
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount,
    u.user_id,
    u.name
FROM booking_commercials bc
JOIN bookings b 
    ON bc.booking_id = b.booking_id
JOIN users u 
    ON b.user_id = u.user_id
JOIN items i 
    ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
GROUP BY year_month, bc.bill_id, u.user_id, u.name
ORDER BY year_month, bill_amount DESC;
