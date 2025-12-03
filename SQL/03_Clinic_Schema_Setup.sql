-- ==============================
-- 03_Clinic_Schema_Setup.sql
-- ==============================

USE platinumrx_assignment;

-- =================
-- CLINICS TABLE
-- =================

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

INSERT INTO clinics VALUES
('cnc-001', 'Apollo Clinic', 'Hyderabad', 'Telangana', 'India'),
('cnc-002', 'Care Clinic', 'Bangalore', 'Karnataka', 'India');

-- =================
-- CUSTOMER TABLE
-- =================

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

INSERT INTO customer VALUES
('u-001', 'Ravi Kumar', '9876543210'),
('u-002', 'Sita Devi', '9876501234');

-- =================
-- CLINIC SALES TABLE
-- =================

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinic_sales VALUES
('ord-001', 'u-001', 'cnc-001', 2500, '2021-09-15 10:30:00', 'Online'),
('ord-002', 'u-002', 'cnc-002', 4500, '2021-09-20 12:30:00', 'Direct'),
('ord-003', 'u-001', 'cnc-001', 3000, '2021-10-10 11:00:00', 'Online');

-- =================
-- EXPENSES TABLE
-- =================

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(200),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO expenses VALUES
('exp-001', 'cnc-001', 'Medicine Purchase', 1200, '2021-09-18 09:00:00'),
('exp-002', 'cnc-002', 'Electricity Bill', 900, '2021-09-25 08:00:00'),
('exp-003', 'cnc-001', 'Staff Salary', 1500, '2021-10-05 09:00:00');
