INSERT INTO patients (patient_name, age, gender, city)
VALUES
('Rahul Sharma', 25, 'Male', 'Pune'),
('Priya Patil', 30, 'Female', 'Mumbai'),
('Amit Jadhav', 45, 'Male', 'Nashik'),
('Sneha Kulkarni', 28, 'Female', 'Pune'),
('Karan Shah', 50, 'Male', 'Nagpur'),
('Neha Desai', 35, 'Female', 'Pune'),
('Om Mehta', 22, 'Male', 'Mumbai'),
('Riya Joshi', 40, 'Female', 'Nashik');

INSERT INTO doctors (doctor_name, department, salary)
VALUES
('Dr. Amit', 'Cardiology', 90000),
('Dr. Priya', 'Neurology', 85000),
('Dr. Rahul', 'Orthopedics', 80000),
('Dr. Sneha', 'General Medicine', 75000),
('Dr. Karan', 'Pediatrics', 70000);

INSERT INTO appointments (patient_id, doctor_id, appointment_date, status)
VALUES
(1,1,'2026-01-05','Completed'),
(2,2,'2026-01-06','Completed'),
(3,3,'2026-01-07','Cancelled'),
(4,4,'2026-01-08','Completed'),
(5,1,'2026-01-09','Pending'),
(6,5,'2026-01-10','Completed'),
(7,2,'2026-01-11','Completed'),
(8,3,'2026-01-12','Cancelled');

INSERT INTO admissions (patient_id, admission_date, discharge_date)
VALUES
(1,'2026-01-05','2026-01-08'),
(2,'2026-01-06','2026-01-10'),
(3,'2026-01-07','2026-01-12'),
(5,'2026-01-09','2026-01-15');

INSERT INTO billing (patient_id, bill_date, amount, payment_status)
VALUES
(1,'2026-01-08',15000,'Paid'),
(2,'2026-01-10',25000,'Paid'),
(3,'2026-01-12',18000,'Pending'),
(4,'2026-01-12',5000,'Paid'),
(5,'2026-01-15',30000,'Partial');

INSERT INTO payments (bill_id, payment_date, amount, payment_method)
VALUES
(1,'2026-01-08',15000,'UPI'),
(2,'2026-01-10',25000,'Card'),
(4,'2026-01-12',5000,'Cash'),
(5,'2026-01-15',10000,'UPI');
