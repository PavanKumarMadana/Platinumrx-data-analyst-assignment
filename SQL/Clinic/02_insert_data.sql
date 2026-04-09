-- Insert sample data for Clinic Management System

INSERT INTO clinics VALUES
(1, 'City Health Clinic', 'New York', 'NY', 'USA'),
(2, 'Downtown Medical', 'Los Angeles', 'CA', 'USA'),
(3, 'Suburban Care', 'Chicago', 'IL', 'USA'),
(4, 'Metro Clinic', 'Houston', 'TX', 'USA');

INSERT INTO customer VALUES
(1, 'John Doe', '123-456-7890'),
(2, 'Jane Smith', '098-765-4321'),
(3, 'Bob Johnson', '555-123-4567'),
(4, 'Alice Brown', '444-555-6666'),
(5, 'Charlie Wilson', '777-888-9999');

INSERT INTO clinic_sales VALUES
(1, 1, 1, 5000.00, '2021-10-01 10:00:00', 'Online'),
(2, 2, 1, 3000.00, '2021-10-15 14:00:00', 'In-person'),
(3, 3, 2, 4500.00, '2021-11-01 09:00:00', 'Online'),
(4, 4, 2, 3500.00, '2021-11-15 16:00:00', 'In-person'),
(5, 5, 3, 6000.00, '2021-12-01 11:00:00', 'Online'),
(6, 1, 3, 4000.00, '2021-12-15 13:00:00', 'In-person'),
(7, 2, 4, 5500.00, '2021-10-20 15:00:00', 'Online'),
(8, 3, 4, 2500.00, '2021-11-10 12:00:00', 'In-person');

INSERT INTO expenses VALUES
(1, 1, 'Staff Salaries', 2000.00, '2021-10-01'),
(2, 1, 'Equipment Maintenance', 1500.00, '2021-10-15'),
(3, 2, 'Staff Salaries', 2200.00, '2021-11-01'),
(4, 2, 'Equipment Maintenance', 1800.00, '2021-11-15'),
(5, 3, 'Staff Salaries', 2500.00, '2021-12-01'),
(6, 3, 'Equipment Maintenance', 2000.00, '2021-12-15'),
(7, 4, 'Staff Salaries', 1800.00, '2021-10-20'),
(8, 4, 'Equipment Maintenance', 1200.00, '2021-11-10');