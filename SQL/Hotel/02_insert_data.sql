-- Insert sample data for Hotel Management System

INSERT INTO users VALUES
(1, 'John Doe', '123-456-7890', 'john@example.com', '123 Main St'),
(2, 'Jane Smith', '098-765-4321', 'jane@example.com', '456 Oak Ave'),
(3, 'Bob Johnson', '555-123-4567', 'bob@example.com', '789 Pine Rd');

INSERT INTO bookings VALUES
(1, '2021-10-01', '101', 1),
(2, '2021-11-15', '102', 2),
(3, '2021-11-20', '201', 3),
(4, '2021-12-01', '102', 1),
(5, '2021-10-05', '101', 2);

INSERT INTO items VALUES
(1, 'Breakfast', 20.00),
(2, 'Laundry', 15.00),
(3, 'Mini Bar', 10.00);

INSERT INTO booking_commercials VALUES
(1, 1, 1001, '2021-10-01', 1, 2),
(2, 1, 1001, '2021-10-01', 2, 1),
(3, 2, 1002, '2021-11-15', 1, 2),
(4, 2, 1002, '2021-11-15', 3, 3),
(5, 3, 1003, '2021-11-20', 1, 1),
(6, 3, 1003, '2021-11-20', 2, 2),
(7, 4, 1004, '2021-12-01', 1, 1),
(8, 5, 1005, '2021-10-05', 2, 1);