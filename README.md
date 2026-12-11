# 🏥 Hospital Management Analytics – MySQL Project

## 📌 Project Overview

Hospital Management Analytics is a beginner-friendly SQL project developed using **MySQL** to analyze hospital operations and understand patient, doctor, appointment, admission, billing, and payment data.

The project demonstrates practical SQL skills through queries ranging from basic operations to aggregate functions, joins, and window functions.

## 🎯 Project Objectives

- Manage and analyze patient information.
- Analyze doctor and department information.
- Track patient appointments and admissions.
- Analyze hospital billing and payment records.
- Generate meaningful insights using SQL queries.
- Practise SQL concepts commonly used by Data Analysts.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Language:** SQL
- **Tools:** MySQL Workbench, Git, GitHub

## 🗂️ Database Structure

The project contains exactly **6 tables**:

| Table Name | Description |
|---|---|
| `patients` | Stores patient details |
| `doctors` | Stores doctor information |
| `appointments` | Stores appointment records |
| `admissions` | Stores patient admission details |
| `billing` | Stores hospital billing records |
| `payments` | Stores payment transactions |

## 📁 Project Folder Structure

```text
Hospital-Management-SQL/
│
├── database/
│   ├── create_tables.sql
│   └── insert_sample_data.sql
│
├── queries/
│   ├── basic_queries.sql
│   ├── aggregate_queries.sql
│   └── join_queries.sql
│
└── README.md
```

## 📚 SQL Concepts Covered

### 1. Basic SQL Queries
- SELECT
- WHERE
- AND, OR, NOT
- ORDER BY
- LIMIT
- DISTINCT
- BETWEEN
- IN
- LIKE
- UPDATE
- DELETE

### 2. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING

### 3. SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### 4. Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- SUM() OVER()
- AVG() OVER()
- COUNT() OVER()
- LAG()
- LEAD()
- PARTITION BY

## 📊 Business Questions

This project answers practical hospital management questions:

1. How many patients are registered in the hospital?
2. What is the average age of patients?
3. How many doctors work in each department?
4. How many appointments are completed, pending, or cancelled?
5. What is the total hospital billing amount?
6. How much payment has been collected?
7. Which patients have not booked appointments?
8. Which doctors have no appointments?
9. What is the average salary of doctors?
10. Which patients have pending or partial bills?
11. What is the ranking of doctors based on salary?
12. What is the running total of hospital bills?

## ⚙️ How to Run This Project

**Step 1:** Install MySQL and open MySQL Workbench.

**Step 2:** Clone this repository:

```bash
git clone https://github.com/YOUR-USERNAME/Hospital-Management-SQL.git
```

**Step 3:** Open the project folder in MySQL Workbench.

**Step 4:** Execute the SQL files in this order:

1. `database/create_tables.sql`
2. `database/insert_sample_data.sql`
3. `queries/basic_queries.sql`
4. `queries/aggregate_queries.sql`
5. `queries/join_queries.sql`

**Step 5:** Execute individual queries and view the results.

## 📈 Project Learning Outcomes

Through this project, I practised:

- Creating relational databases and tables.
- Using primary keys and foreign keys.
- Retrieving and filtering data.
- Performing calculations using aggregate functions.
- Combining multiple tables using SQL joins.
- Applying window functions for analytical queries.
- Solving real-world business questions using SQL.

## 👨‍💻 Author

**Om Jadhav**

Aspiring Data Analyst | Mechanical Engineering Student

Skills: MySQL | SQL | Excel | Data Analytics

## ⭐ Support

If you find this project useful, consider giving this repository a star ⭐ on GitHub.
