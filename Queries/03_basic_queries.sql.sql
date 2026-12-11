USE hospital_management;


-- ============================================
-- 1. SELECT QUERIES
-- ============================================

-- Q1. Display all patients.
SELECT * FROM patients;

-- Q2. Display all doctors.
SELECT * FROM doctors;

-- Q3. Display all appointments.
SELECT * FROM appointments;

-- Q4. Display patient names and their cities.
SELECT patient_name, city
FROM patients;

-- Q5. Display doctor names and departments.
SELECT doctor_name, department
FROM doctors;


-- ============================================
-- 2. WHERE CLAUSE
-- ============================================

-- Q6. Find patients from Pune.
SELECT *
FROM patients
WHERE city = 'Pune';

-- Q7. Find male patients.
SELECT *
FROM patients
WHERE gender = 'Male';

-- Q8. Find patients older than 30.
SELECT *
FROM patients
WHERE age > 30;

-- Q9. Find doctors with salary above 80000.
SELECT *
FROM doctors
WHERE salary > 80000;

-- Q10. Find completed appointments.
SELECT *
FROM appointments
WHERE status = 'Completed';


-- ============================================
-- 3. AND, OR, NOT OPERATORS
-- ============================================

-- Q11. Find female patients from Pune.
SELECT *
FROM patients
WHERE gender = 'Female'
AND city = 'Pune';

-- Q12. Find patients from Pune or Mumbai.
SELECT *
FROM patients
WHERE city = 'Pune'
OR city = 'Mumbai';

-- Q13. Find appointments that are not cancelled.
SELECT *
FROM appointments
WHERE NOT status = 'Cancelled';


-- ============================================
-- 4. ORDER BY
-- ============================================

-- Q14. Sort patients by age (ascending).
SELECT *
FROM patients
ORDER BY age ASC;

-- Q15. Sort patients by age (descending).
SELECT *
FROM patients
ORDER BY age DESC;

-- Q16. Sort doctors by salary (highest first).
SELECT *
FROM doctors
ORDER BY salary DESC;

-- Q17. Display latest appointments first.
SELECT *
FROM appointments
ORDER BY appointment_date DESC;


-- ============================================
-- 5. LIMIT And OFFSET
-- ============================================

-- Q18. Display first 5 patients.
SELECT *
FROM patients
LIMIT 5;

-- Q19. Skip top 3 highest-paid doctors.
SELECT *
FROM doctors
ORDER BY salary DESC
LIMIT 3 OFFSET 3;


-- ============================================
-- 6. DISTINCT
-- ============================================

-- Q20. Find all unique cities.
SELECT DISTINCT city
FROM patients;

-- Q21. Find all unique departments.
SELECT DISTINCT department
FROM doctors;

-- Q22. Find all unique appointment statuses.
SELECT DISTINCT status
FROM appointments;


-- ============================================
-- 7. BETWEEN, IN, LIKE
-- ============================================

-- Q23. Find patients aged between 25 and 40.
SELECT *
FROM patients
WHERE age BETWEEN 25 AND 40;

-- Q24. Find patients from selected cities.
SELECT *
FROM patients
WHERE city IN ('Pune', 'Mumbai', 'Nashik');

-- Q25. Find patients whose names start with R.
SELECT *
FROM patients
WHERE patient_name LIKE 'R%';

-- Q26. Find doctors whose names contain 'a'.
SELECT *
FROM doctors
WHERE doctor_name LIKE '%a%';


-- ============================================
-- 8. CALCULATED COLUMNS
-- ============================================

-- Q27. Display doctors with annual salary.
SELECT
    doctor_name,
    salary,
    salary * 12 AS annual_salary
FROM doctors;

-- Q28. Calculate patient age category.
SELECT
    patient_name,
    age,
    CASE
        WHEN age < 18 THEN 'Child'
        WHEN age < 60 THEN 'Adult'
        ELSE 'Senior Citizen'
    END AS age_category
FROM patients;


-- ============================================
-- 9. UPDATE QUERIES
-- ============================================

-- Q29. Update patient city.
UPDATE patients
SET city = 'Pune'
WHERE patient_id = 7;

-- Q30. Update doctor salary.
UPDATE doctors
SET salary = 95000
WHERE doctor_id = 1;


-- ============================================
-- 10. DELETE QUERY
-- ============================================

-- Q31. Delete a specific appointment.

-- DELETE FROM appointments
-- WHERE appointment_id = 8;



