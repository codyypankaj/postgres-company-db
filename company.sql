-- Temporary tables and fictional data for a single PostgreSQL session.
CREATE TEMP TABLE departments (
    department_id integer PRIMARY KEY,
    name text NOT NULL UNIQUE
);

CREATE TEMP TABLE employees (
    employee_id integer PRIMARY KEY,
    name text NOT NULL,
    department_id integer NOT NULL REFERENCES departments (department_id),
    monthly_salary_inr integer NOT NULL CHECK (monthly_salary_inr > 0)
);

INSERT INTO departments VALUES (1, 'Engineering'), (2, 'Design'), (3, 'Sales');
INSERT INTO employees VALUES
    (1, 'Asha', 1, 45000),
    (2, 'Ravi', 1, 55000),
    (3, 'Meera', 2, 40000);

-- 1. How many employees are in each department, including empty departments?
SELECT d.name AS department, COUNT(e.employee_id) AS headcount
FROM departments AS d
LEFT JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.name
ORDER BY headcount DESC, department;

-- 2. Which employees earn more than the average for their own department?
WITH salaries AS (
    SELECT e.name AS employee, d.name AS department, e.monthly_salary_inr,
           AVG(e.monthly_salary_inr) OVER (PARTITION BY e.department_id) AS department_avg
    FROM employees AS e
    JOIN departments AS d ON d.department_id = e.department_id
)
SELECT employee, department, monthly_salary_inr, ROUND(department_avg) AS department_avg_inr
FROM salaries
WHERE monthly_salary_inr > department_avg
ORDER BY employee;
