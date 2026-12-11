USE hospital_management;

-- ==========================================
-- PART 1: INNER JOIN
-- ==========================================

-- Q1. Display appointments with patient names
SELECT
    p.patient_name,
    a.appointment_date,
    a.status
FROM patients p
INNER JOIN appointments a
ON p.patient_id = a.patient_id;


-- Q2. Display appointments with doctor names
SELECT
    d.doctor_name,
    a.appointment_date,
    a.status
FROM doctors d
INNER JOIN appointments a
ON d.doctor_id = a.doctor_id;


-- Q3. Display patient names and their doctors
SELECT
    p.patient_name,
    d.doctor_name,
    d.department,
    a.appointment_date
FROM appointments a
INNER JOIN patients p
ON a.patient_id = p.patient_id
INNER JOIN doctors d
ON a.doctor_id = d.doctor_id;


-- Q4. Display patient billing details
SELECT
    p.patient_name,
    b.bill_date,
    b.amount,
    b.payment_status
FROM patients p
INNER JOIN billing b
ON p.patient_id = b.patient_id;


-- Q5. Display payment details with patient names
SELECT
    p.patient_name,
    pay.payment_date,
    pay.amount,
    pay.payment_method
FROM patients p
INNER JOIN billing b
ON p.patient_id = b.patient_id
INNER JOIN payments pay
ON b.bill_id = pay.bill_id;


-- Q6. Display patients with admission details
SELECT
    p.patient_name,
    ad.admission_date,
    ad.discharge_date
FROM patients p
INNER JOIN admissions ad
ON p.patient_id = ad.patient_id;


-- ==========================================
-- PART 2: LEFT JOIN
-- ==========================================

-- Q7. Display all patients and their appointments
SELECT
    p.patient_name,
    a.appointment_date,
    a.status
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id;


-- Q8. Find patients who have not booked appointments
SELECT
    p.patient_id,
    p.patient_name
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;


-- Q9. Display all doctors and their appointments
SELECT
    d.doctor_name,
    a.appointment_date,
    a.status
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id;


-- Q10. Find doctors who have no appointments
SELECT
    d.doctor_id,
    d.doctor_name
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;


-- Q11. Display all patients and their billing details
SELECT
    p.patient_name,
    b.bill_date,
    b.amount,
    b.payment_status
FROM patients p
LEFT JOIN billing b
ON p.patient_id = b.patient_id;


-- Q12. Display all patients and their admission details
SELECT
    p.patient_name,
    ad.admission_date,
    ad.discharge_date
FROM patients p
LEFT JOIN admissions ad
ON p.patient_id = ad.patient_id;


-- ==========================================
-- PART 3: RIGHT JOIN
-- ==========================================

-- Q13. Display all appointments with patient names
SELECT
    p.patient_name,
    a.appointment_date,
    a.status
FROM patients p
RIGHT JOIN appointments a
ON p.patient_id = a.patient_id;


-- Q14. Display all appointments with doctor names
SELECT
    d.doctor_name,
    a.appointment_date,
    a.status
FROM doctors d
RIGHT JOIN appointments a
ON d.doctor_id = a.doctor_id;


-- Q15. Display all bills with patient names
SELECT
    p.patient_name,
    b.bill_id,
    b.amount,
    b.payment_status
FROM patients p
RIGHT JOIN billing b
ON p.patient_id = b.patient_id;


-- Q16. Display all payments with bill details
SELECT
    b.bill_id,
    pay.payment_date,
    pay.amount,
    pay.payment_method
FROM billing b
RIGHT JOIN payments pay
ON b.bill_id = pay.bill_id;


-- Q17. Display all admissions with patient names
SELECT
    p.patient_name,
    ad.admission_date,
    ad.discharge_date
FROM patients p
RIGHT JOIN admissions ad
ON p.patient_id = ad.patient_id;


-- ==========================================
-- PART 4: WINDOW FUNCTIONS
-- ==========================================

USE hospital_management;

-- Q18. Assign row numbers to patients by age
SELECT
    patient_name,
    age,
    ROW_NUMBER() OVER (ORDER BY age DESC) AS row_num
FROM patients;


-- Q19. Rank doctors based on salary
SELECT
    doctor_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM doctors;


-- Q20. Rank patients based on age without gaps
SELECT
    patient_name,
    age,
    DENSE_RANK() OVER (ORDER BY age DESC) AS age_rank
FROM patients;


-- Q21. Find average salary in each department
SELECT
    doctor_name,
    department,
    salary,
    AVG(salary) OVER (PARTITION BY department) AS department_avg_salary
FROM doctors;


-- Q22. Calculate total salary of all doctors
SELECT
    doctor_name,
    salary,
    SUM(salary) OVER () AS total_salary
FROM doctors;


-- Q23. Count patients in each city
SELECT
    patient_name,
    city,
    COUNT(*) OVER (PARTITION BY city) AS patients_in_city
FROM patients;


-- Q24. Calculate running total of bill amounts
SELECT
    bill_id,
    bill_date,
    amount,
    SUM(amount) OVER (
        ORDER BY bill_date, bill_id
    ) AS running_total
FROM billing;


-- Q25. Find previous bill amount using LAG()
SELECT
    bill_id,
    bill_date,
    amount,
    LAG(amount) OVER (
        ORDER BY bill_date, bill_id
    ) AS previous_bill_amount
FROM billing;


-- Q26. Find next bill amount using LEAD()
SELECT
    bill_id,
    bill_date,
    amount,
    LEAD(amount) OVER (
        ORDER BY bill_date, bill_id
    ) AS next_bill_amount
FROM billing;


-- Q27. Rank doctors within each department
SELECT
    doctor_name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS department_salary_rank
FROM doctors;


-- Q28. Calculate average bill amount for each patient
SELECT
    patient_id,
    bill_id,
    amount,
    AVG(amount) OVER (
        PARTITION BY patient_id
    ) AS patient_average_bill
FROM billing;

