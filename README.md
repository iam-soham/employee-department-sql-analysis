# Employee & Department Analysis (SQL)

60 SQL queries on a small two-table MySQL database, progressing from basic filtering to window functions and CTEs.

**Tools:** MySQL 8.0, MySQL Workbench

## Database schema

One department has many employees. `employees.dept_id` is a foreign key to `department.dept_id`.

![ER diagram](images/er-diagram.png)

| Table | Rows | Columns |
|---|---|---|
| `department` | 5 | `dept_id`, `dept_name` |
| `employees` | 10 | `emp_id`, `emp_name`, `dept_id`, `salary`, `city` |

One employee (Meera) has no department on purpose, to show how different joins treat missing values.

## Topics covered

| Questions | Topic |
|---|---|
| Q1–Q7 | Filtering, sorting, `LIMIT` |
| Q8–Q13 | Aggregates, `GROUP BY`, `HAVING` |
| Q14–Q18 | Scalar functions, `CASE` |
| Q19–Q34 | INNER, LEFT, CROSS and SELF joins, simulated FULL OUTER join |
| Q35–Q44 | Subqueries |
| Q45–Q56 | `RANK`, `DENSE_RANK`, `ROW_NUMBER`, `LAG`, `LEAD`, running totals |
| Q57–Q60 | Common table expressions |

## Sample query: highest-paid employee in each department

```sql
WITH rank_table AS (
    SELECT e.emp_id, e.emp_name, e.salary, d.dept_name,
           RANK() OVER (PARTITION BY d.dept_name ORDER BY e.salary DESC) AS salary_rank
    FROM employees e
    JOIN department d ON d.dept_id = e.dept_id
)
SELECT emp_id, emp_name, salary, dept_name
FROM rank_table
WHERE salary_rank = 1;
```

## Key findings

- The total salary bill is 600,000, with an average of 60,000 (range 45,000 to 80,000).
- IT has 3 employees and 34.2% of the salary bill.
- Finance has the highest average salary (80,000, from a single employee).
- Pune has 4 of 10 employees and 45% of the salary bill.
- `INNER JOIN` drops the employee with no department; `LEFT JOIN` keeps her.

## Query editor

![SQL script in MySQL Workbench](images/mysql-workbench.png)

## How to run

1. Install MySQL 8.0 or later (needed for window functions and CTEs).
2. Open `employee_department_analysis.sql` in MySQL Workbench.
3. Run the setup statements first, then the queries.

## Files

- `employee_department_analysis.sql`: database setup and all 60 queries
- `Employee_Department_Analysis_Report.pdf`: full report with outputs and explanations

## Limitations

The dataset is deliberately tiny, so the results demonstrate SQL technique rather than real business trends.

## Author

**Soham Bhagwat** · [GitHub](https://github.com/iam-soham)

Completed during SQL training at Seven Mentor Training Institute, Pune, under Aniruddha Jadhav Sir.
