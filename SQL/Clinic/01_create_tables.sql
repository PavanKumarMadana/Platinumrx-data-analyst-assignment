-- Clinic Schema Setup
-- Create tables for Clinic Management System

CREATE TABLE clinics (
    cid INTEGER PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid INTEGER PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid INTEGER PRIMARY KEY,
    uid INTEGER,
    cid INTEGER,
    amount REAL,
    datetime TEXT,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid INTEGER PRIMARY KEY,
    cid INTEGER,
    description VARCHAR(200),
    amount REAL,
    datetime TEXT,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);