--- CLINIC MANAGEMENT SYSTEM — TABLE CREATION

--- 1️ clinics Table


CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(150),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);


--- 2️ customer Table


CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(150),
    mobile VARCHAR(20)
);


--- 3️ clinic_sales Table

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(12,2),
    datetime TIMESTAMP,
    sales_channel VARCHAR(50),

    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


--- 4️ expenses Table


CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(12,2),
    datetime TIMESTAMP,

    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


--- SAMPLE DATA INSERTION

--- 1️ Insert Clinics**


INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ Clinic', 'LoremCity', 'IpsumState', 'DolorLand'),
('cnc-0100002', 'Sunrise Health', 'Kolkata', 'West Bengal', 'India'),
('cnc-0100003', 'Health First', 'Bangalore', 'Karnataka', 'India'),
('cnc-0100004', 'CarePlus Clinic', 'Mumbai', 'Maharashtra', 'India'),
('cnc-0100005', 'Wellness Center', 'Delhi', 'Delhi', 'India');


---2️ Insert Customers


INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'John Doe', '97XXXXXXXX'),
('cust-002', 'Amit Sharma', '98XXXXXXXX'),
('cust-003', 'Priya Verma', '99XXXXXXXX'),
('cust-004', 'Rohit Kumar', '95XXXXXXXX'),
('cust-005', 'Sarah Lee', '96XXXXXXXX');


--- 3️ Insert Clinic Sales


INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'cust-002', 'cnc-0100002', 15000, '2021-09-12 10:20:00', 'website'),
('ord-00100-00102', 'cust-003', 'cnc-0100003', 18000, '2021-11-15 15:45:00', 'walkin'),
('ord-00100-00103', 'cust-004', 'cnc-0100004', 22000, '2021-09-01 09:00:00', 'website'),
('ord-00100-00104', 'cust-005', 'cnc-0100005', 13000, '2021-09-25 18:00:00', 'walkin'),
('ord-00100-00105', 'cust-002', 'cnc-0100001', 26000, '2021-11-01 14:30:00', 'sodat'),
('ord-00100-00106', 'bk-09f3e-95hj', 'cnc-0100003', 30000, '2021-09-20 12:00:00', 'website');


--- 4️ Insert Expenses


INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'First-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'Utility Bills', 1200, '2021-09-05 10:00:00'),
('exp-0100-00102', 'cnc-0100003', 'Staff Salary', 9000, '2021-09-30 09:00:00'),
('exp-0100-00103', 'cnc-0100004', 'Medical Equipment', 4500, '2021-11-10 12:00:00'),
('exp-0100-00104', 'cnc-0100005', 'Maintenance', 2000, '2021-09-18 16:00:00'),
('exp-0100-00105', 'cnc-0100001', 'Cleaning supplies', 800, '2021-11-02 14:10:00'),
('exp-0100-00106', 'cnc-0100003', 'Electricity bill', 1800, '2021-11-12 08:10:00');

