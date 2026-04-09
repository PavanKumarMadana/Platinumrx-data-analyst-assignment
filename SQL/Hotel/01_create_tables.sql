-- Hotel Schema Setup
-- Create tables for Hotel Management System

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(200)
);

CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    booking_date TEXT,
    room_no VARCHAR(10),
    user_id INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate REAL
);

CREATE TABLE booking_commercials (
    id INTEGER PRIMARY KEY,
    booking_id INTEGER,
    bill_id INTEGER,
    bill_date TEXT,
    item_id INTEGER,
    item_quantity INTEGER,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);