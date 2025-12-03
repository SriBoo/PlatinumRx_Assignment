-- ===============================
-- 01_Hotel_Schema_Setup.sql
-- ===============================

-- =================
-- USERS TABLE
-- =================
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('u-002', 'David Smith', '98XXXXXXXX', 'david@example.com', 'YY, Street Z, DEF City');

-- =================
-- BOOKINGS TABLE
-- =================
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-101', '21wrcxuy-67erfn'),
('bk-002', '2021-11-15 10:30:00', 'rm-102', '21wrcxuy-67erfn'),
('bk-003', '2021-11-20 12:00:00', 'rm-201', 'u-002');

-- =================
-- ITEMS TABLE
-- =================
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

INSERT INTO items VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-003', 'Paneer Curry', 150);

-- ============================
-- BOOKING_COMMERCIALS TABLE
-- ============================
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO booking_commercials VALUES
('bc-001', 'bk-09f3e-95hj', 'bl-001', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('bc-002', 'bk-09f3e-95hj', 'bl-001', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('bc-003', 'bk-002', 'bl-002', '2021-11-15 13:00:00', 'itm-003', 5),
('bc-004', 'bk-003', 'bl-003', '2021-11-20 15:00:00', 'itm-a07vh-aer8', 10);
