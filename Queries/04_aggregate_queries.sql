USE hospital_management;

-- Q1. Count total patients
SELECT COUNT(*) AS total_patients
FROM patients;

-- Q2. Count total doctors
SELECT COUNT(*) AS total_doctors
FROM doctors;

-- Q3. Find average patient age
SELECT AVG(age) AS average_patient_age
FROM patients;

-- Q4. Find youngest and oldest patient
SELECT
    MIN(age) AS youngest_patient,
    MAX(age) AS oldest_patient
FROM patients;

-- Q5. Find average doctor salary
SELECT AVG(salary) AS average_salary
FROM doctors;

-- Q6. Find total doctor salary expense
SELECT SUM(salary) AS total_salary_expense
FROM doctors;

-- Q7. Count patients by gender
SELECT gender, COUNT(*) AS total_patients
FROM patients
GROUP BY gender;

-- Q8. Count patients by city
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city;

-- Q9. Count doctors by department
SELECT department, COUNT(*) AS total_doctors
FROM doctors
GROUP BY department;

-- Q10. Count appointments by status
SELECT status, COUNT(*) AS total_appointments
FROM appointments
GROUP BY status;

-- Q11. Calculate total billing amount
SELECT SUM(amount) AS total_billing_amount
FROM billing;

-- Q12. Calculate average bill amount
SELECT AVG(amount) AS average_bill_amount
FROM billing;

-- Q13. Find total billing amount by payment status
SELECT payment_status, SUM(amount) AS total_amount
FROM billing
GROUP BY payment_status;

-- Q14. Count appointments for each doctor
SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id;

-- Q15. Find total payments by payment method
SELECT payment_method, SUM(amount) AS total_payment
FROM payments
GROUP BY payment_method;

-- Q16. Find departments having more than one doctor
SELECT department, COUNT(*) AS total_doctors
FROM doctors
GROUP BY department
HAVING COUNT(*) > 1;

-- Q17. Find cities having more than one patient
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
HAVING COUNT(*) > 1;

-- Q18. Find payment methods with total payments above 10000
SELECT payment_method, SUM(amount) AS total_payment
FROM payments
GROUP BY payment_method
HAVING SUM(amount) > 10000;

-- Q19. Count patients whose age is above 30
SELECT COUNT(*) AS patients_above_30
FROM patients
WHERE age > 30;

-- Q20. Calculate total amount collected through payments
SELECT SUM(amount) AS total_amount_collected
FROM payments;
