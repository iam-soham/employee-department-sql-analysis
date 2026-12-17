-- ============================================================
-- Employee & Department Analysis
-- SQL Project
-- Prepared By : Soham Bhagwat
-- Institute   : Seven Mentor Training Institute, Pune
-- Trainer     : Aniruddha Jadhav Sir
-- ============================================================
-- Includes:
-- Basic SQL | Functions | Aggregates | JOINs | Subqueries | CTEs | Window Functions
-- ============================================================

-- ============================================================
-- TABLE OF CONTENTS
-- ============================================================
-- SECTION 1: BASIC QUERIES (Filtering, Sorting, Limiting)                      Q1-Q7
-- SECTION 2: AGGREGATE FUNCTIONS (SUM, AVG, MAX, MIN, COUNT, GROUP BY, HAVING) Q8-Q13
-- SECTION 3: SCALAR / STRING FUNCTIONS & CASE                                  Q14-Q18
-- SECTION 4: JOINS                                                             Q19-Q34
-- SECTION 5: SUBQUERIES                                                        Q35-Q44
-- SECTION 6: WINDOW FUNCTIONS                                                  Q45-Q56
-- SECTION 7: CTEs (Common Table Expressions with Window Functions)             Q57-Q60
-----------------------------------------------------------------------------------------

-- ============================================================
-- DATABASE & TABLE SETUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS project1;
USE project1;

-- Department Table: 
CREATE TABLE department (
                        dept_id INT PRIMARY KEY,
                        dept_name VARCHAR(50)
                    );

INSERT INTO department (dept_id, dept_name)
VALUES
    (1, 'IT'),
    (2, 'HR'),
    (3, 'Sales'),
    (4, 'Finance'),
    (5, 'Marketing');


-- Employees Table
CREATE TABLE employees (
                        emp_id INT PRIMARY KEY,
                        emp_name VARCHAR(50),
                        dept_id INT,
                        salary DECIMAL(10,2),
                        city VARCHAR(50),
                        FOREIGN KEY (dept_id) REFERENCES department(dept_id)
                    );

INSERT INTO employees (emp_id, emp_name, dept_id, salary, city) 
VALUES
    (101, 'Amit',   1,    60000, 'Pune'),
    (102, 'Sachin', 2,    45000, 'Mumbai'),
    (103, 'Priya',  1,    75000, 'Pune'),
    (104, 'Sneha',  2,    50000, 'Delhi'),
    (105, 'Neha',   2,    55000, 'Pune'),
    (106, 'Rohit',  3,    65000, 'Mumbai'),
    (107, 'Pooja',  1,    70000, 'Nashik'),
    (108, 'Karan',  4,    80000, 'Pune'),
    (109, 'Rahul',  5,    52000, 'Nagpur'),
    (110, 'Meera',  NULL, 48000, 'Kolkata');   -- employee without a department


-- ============================================================
-- SECTION 1: BASIC QUERIES (Filtering, Sorting, Limiting)
-- ============================================================

-- Q1. Display employees who live in Pune.
SELECT *
FROM employees
WHERE city = 'Pune';

-- Q2. Display employees earning more than 60000.
SELECT *
FROM employees
WHERE salary > 60000;

-- Q3. Display employees earning between 50000 and 70000.
SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 70000;

-- Q4. Display employees from Pune or Mumbai.
SELECT *
FROM employees
WHERE city IN ('Pune', 'Mumbai');

-- Q5. Display employees whose name starts with P.
SELECT *
FROM employees
WHERE emp_name LIKE 'P%';

-- Q6. Display employees in descending order of salary.
SELECT *
FROM employees
ORDER BY salary DESC;

-- Q7. Display the top 3 highest-paid employees.
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 3;


-- ============================================================================
-- SECTION 2: AGGREGATE FUNCTIONS (SUM, AVG, MAX, MIN, COUNT, GROUP BY, HAVING)
-- ============================================================================

-- Q8. Find the total salary paid to all employees.
SELECT SUM(salary) AS total_salary
FROM employees;

-- Q9. Find the average employee salary.
SELECT AVG(salary) AS average_salary
FROM employees;

-- Q10. Find the highest and lowest salaries.
SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- Q11. Count the total number of employees.
SELECT COUNT(*) AS total_employees
FROM employees;

-- Q12. Find total salary by city.
SELECT city, SUM(salary) AS total_salary
FROM employees
GROUP BY city;

-- Q13. Find departments whose average salary is greater than 60000.
SELECT 
    dept_id, 
    ROUND(AVG(salary), 1) AS average_salary
FROM employees
GROUP BY dept_id
HAVING AVG(salary) > 60000;


-- ============================================================
-- SECTION 3: SCALAR / STRING FUNCTIONS & CASE
-- ============================================================

-- Q14. Display employee names in uppercase.
SELECT emp_name, UPPER(emp_name) AS upper_name
FROM employees;

-- Q15. Display employee names in lowercase.
SELECT emp_name, LOWER(emp_name) AS lower_name
FROM employees;

-- Q16. Display the length of each employee name.
SELECT emp_name, LENGTH(emp_name) AS name_length
FROM employees;

-- Q17. Display salary after adding a 10% bonus.
SELECT 
    emp_name, 
    salary, 
    salary * 1.10 AS salary_with_bonus
FROM employees;

-- Q18. Display salary category using CASE.
SELECT
    emp_name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 'High'
        WHEN salary >= 55000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees;


-- ============================================================
-- SECTION 4: JOINS
-- ============================================================


-- ------------------------------------------------------------
-- INNER JOIN
-- ------------------------------------------------------------

-- Q19. Display employee name and department name.
SELECT 
    e.emp_name, 
    d.dept_name
FROM employees e
INNER JOIN department d
    ON e.dept_id = d.dept_id;

-- Q20. Display employees working in the IT department.
SELECT 
    e.emp_name, 
    d.dept_name
FROM employees e
INNER JOIN department d
    ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

-- Q21. Display employee name, department and salary.
SELECT 
    e.emp_name, 
    d.dept_name, 
    e.salary
FROM employees e
INNER JOIN department d
    ON e.dept_id = d.dept_id
ORDER BY e.salary DESC;


-- ------------------------------------------------------------
-- LEFT JOIN
-- ------------------------------------------------------------

-- Q22. Display all employees including those without a department.
SELECT 
    e.emp_name, 
    d.dept_name
FROM employees e
LEFT JOIN department d
    ON e.dept_id = d.dept_id;

-- Q23. Find employees who do not belong to any department.
SELECT e.emp_name
FROM employees e
LEFT JOIN department d
    ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL;

-- Q24. Display all departments and their employees, including empty departments.
SELECT 
    d.dept_name, 
    e.emp_name
FROM department d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id
ORDER BY d.dept_id;


-- ------------------------------------------------------------
-- CROSS JOIN
-- ------------------------------------------------------------

-- Q25. Create every possible employee-department combination.
SELECT e.emp_name, d.dept_name
FROM employees e
CROSS JOIN department d;


-- ------------------------------------------------------------
-- SELF JOIN
-- ------------------------------------------------------------

-- Q26. Find employees earning more than Amit.
SELECT
    e.emp_name,
    e.salary
FROM employees e
JOIN employees a
    ON a.emp_name = 'Amit'
WHERE e.salary > a.salary;


-- ------------------------------------------------------------
-- FULL OUTER JOIN SIMULATION
-- MySQL does NOT support FULL OUTER JOIN directly.
-- LEFT JOIN + RIGHT JOIN with UNION can simulate it.
-- ------------------------------------------------------------

-- Q27. Display all employees and all departments, including unmatched rows.
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
LEFT JOIN department d
    ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN department d
    ON e.dept_id = d.dept_id;

-- Q28. Find all unmatched employees and departments.
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
LEFT JOIN department d
    ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL

UNION

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees e
RIGHT JOIN department d
    ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;

-- ------------------------------------------------------------
-- JOIN + AGGREGATE
-- ------------------------------------------------------------

-- Q29. Find number of employees in each department with department names (including empty departments).
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS employee_count
FROM department d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Q30. Find total salary for each department (including empty departments).
SELECT
    d.dept_name,
    ROUND(SUM(e.salary), 1) AS total_salary
FROM department d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Q31. Find average salary for each department (including empty departments).
SELECT
    d.dept_name,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM department d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Q32. Find the number of employees in each department (INNER JOIN version, with dept ID).
SELECT
    d.dept_id,
    d.dept_name,
    COUNT(e.emp_id) AS employee_count
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;

-- Q33. Find average salary by department (INNER JOIN version, with dept ID).
SELECT
    d.dept_id,
    d.dept_name,
    ROUND(AVG(e.salary), 1) AS average_salary
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;

-- Q34. Find departments whose total salary is greater than 150000.
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM department d
JOIN employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING SUM(e.salary) > 150000;


-- ============================================================
-- SECTION 5: SUBQUERIES
-- ============================================================

-- Q35. Find employee with highest salary.
SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary = (
                SELECT MAX(salary)
                FROM employees
            );

-- Q36. Find employee with lowest salary.
SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary = (
                SELECT MIN(salary)
                FROM employees
            );

-- Q37. Find employees earning more than average salary.
SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary > (
                SELECT AVG(salary)
                FROM employees
            );

-- Q38. Find employees earning less than average salary.
SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary < (
                SELECT AVG(salary)
                FROM employees
            );

-- Q39. Find employees having the same salary as Amit.
SELECT *
FROM employees
WHERE salary = (
                SELECT salary
                FROM employees
                WHERE emp_name = 'Amit'
            );

-- Q40. Find employees working in the same department as Priya.
SELECT 
    e.emp_id, 
    e.emp_name, 
    d.dept_name
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id
WHERE e.dept_id = (
                    SELECT dept_id
                    FROM employees
                    WHERE emp_name = 'Priya'
                );

-- OR (alternative: compare by department name)

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id
WHERE d.dept_name = (
                    SELECT d.dept_name
                    FROM department d
                    JOIN employees e
                        ON e.dept_id = d.dept_id
                    WHERE e.emp_name = 'Priya'
                );

-- Q41. Find employees earning more than Rahul.
SELECT *
FROM employees
WHERE salary > (
                SELECT salary
                FROM employees
                WHERE emp_name = 'Rahul'
            );

-- Q42. Find employees earning less than Karan.
SELECT *
FROM employees
WHERE salary < (
                SELECT salary
                FROM employees
                WHERE emp_name = 'Karan'
            );

-- Q43. Find employees from departments having average salary greater than 60000.
SELECT
    e.emp_name,
    d.dept_name,
    e.salary
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id
WHERE e.dept_id IN (
                    SELECT dept_id
                    FROM employees
                    GROUP BY dept_id
                    HAVING AVG(salary) > 60000
                );

-- Q44. Find employees who work in the IT department.
SELECT emp_name
FROM employees
WHERE dept_id = (
                SELECT dept_id
                FROM department
                WHERE dept_name = 'IT'
            );


-- ============================================================
-- SECTION 6: WINDOW FUNCTIONS
-- ============================================================

-- Q45. Rank employees with respective departments by salary from highest to lowest.
SELECT
    e.emp_id,
    e.emp_name,
    salary,
    d.dept_name,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id;


-- Q46. Assign a unique row number based on salary.
SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

-- Q47. Rank employees using DENSE_RANK().
SELECT
    emp_name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

-- Q48. Rank employees within each department.
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name,
    salary,
    RANK() OVER(
                PARTITION BY d.dept_name
                ORDER BY salary DESC
            ) AS rank_within_department
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id;


-- Q49. Find the running total of salaries ordered by employee ID.
SELECT
    emp_id,
    emp_name,
    salary,
    SUM(salary) OVER (ORDER BY emp_id) AS running_total
FROM employees;


-- Q50. Calculate the average salary across all employees on every row.
SELECT
    emp_name,
    salary,
    ROUND(AVG(salary) OVER (), 2) AS overall_average_salary
FROM employees;


-- Q51. Compare each employee's salary with the average salary of their department.
SELECT
    e.emp_name,
    d.dept_name,
    e.salary,
    ROUND(
        AVG(salary) OVER (PARTITION BY d.dept_name), 1
        ) AS department_average_salary
FROM employees e
JOIN department d
    ON e.dept_id = d.dept_id;


-- Q52. Show the difference between each employee's salary and department average.
SELECT
    emp_name,
    dept_id,
    salary,
    ROUND(
            salary - AVG(salary) OVER (PARTITION BY dept_id), 1
        )   AS difference_from_dept_average
FROM employees
WHERE dept_id IS NOT NULL;

-- Q53. Show the previous employee's salary using LAG().
SELECT
    emp_id,
    emp_name,
    salary,
    LAG(salary) OVER (ORDER BY emp_id) AS previous_salary
FROM employees;


-- Q54. Show the next employee's salary using LEAD().
SELECT
    emp_id,
    emp_name,
    salary,
    LEAD(salary) OVER (ORDER BY emp_id) AS next_salary
FROM employees;


-- Q55. Find the difference between the current employee's salary
-- and the previous employee's salary.
SELECT
    emp_id,
    emp_name,
    salary,
    salary - LAG(salary) OVER (ORDER BY emp_id) AS salary_difference
FROM employees;


-- Q56. Calculate each employee's percentage contribution
-- to the total salary.
SELECT
    emp_name,
    salary,
    ROUND(
        salary / SUM(salary) OVER () * 100,
        1
    ) AS salary_percentage
FROM employees;


-- ================================================================
-- SECTION 7: CTEs (Common Table Expressions with Window Functions)
-- ================================================================

-- Q57. Find the highest-paid employee in each department using a window function.
WITH rank_table AS(
                    SELECT 
                        e.emp_id,
                        e.emp_name,
                        e.salary,
                        d.dept_name,
                        RANK() OVER(
                                    PARTITION BY d.dept_name
                                    ORDER BY salary DESC
                                    ) AS salary_rank
                    FROM employees e
                    JOIN department d
                        ON d.dept_id = e.dept_id
            )

SELECT 
    emp_id,
    emp_name,
    salary,
    dept_name
FROM rank_table
WHERE salary_rank = 1;


-- Q58. Find the second-highest salary using DENSE_RANK().
WITH salary_ranks AS (
                        SELECT
                            e.emp_name,
                            e.salary,
                            d.dept_name,
                            DENSE_RANK() OVER (ORDER BY e.salary DESC) AS rnk
                        FROM employees e
                        JOIN department d
                            ON d.dept_id = e.dept_id
                    )
SELECT 
    emp_name,
    dept_name, 
    salary
FROM salary_ranks
WHERE rnk = 2;


-- Q59. Find the highest-paid employee from each city.
WITH city_rank AS (
                    SELECT
                        emp_name,
                        city,
                        salary,
                        RANK() OVER (
                                    PARTITION BY city
                                    ORDER BY salary DESC
                                ) AS rnk
                    FROM employees
                )
SELECT emp_name, city, salary
FROM city_rank
WHERE rnk = 1;


-- Q60. Find employees whose salary is above their department average.
WITH employee_data AS (
                    SELECT
                        e.emp_name,
                        d.dept_name,
                        e.salary,
                        AVG(salary) OVER (PARTITION BY d.dept_name) AS dept_avg
                    FROM employees e
                    JOIN department d
                        ON d.dept_id = e.dept_id
                )
SELECT
    emp_name,
    dept_name,
    salary,
    ROUND(dept_avg, 1) AS dept_avg
FROM employee_data
WHERE salary > dept_avg;


-- ============================================================
-- END OF PROJECT
-- ============================================================
