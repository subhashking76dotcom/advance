
CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

INSERT INTO employees (employee_id, first_name, last_name, department, salary) VALUES
(1, 'Alice', 'Smith', 'IT', 95000.00),
(2, 'Bob', 'Johnson', 'IT', 80000.00),
(3, 'Charlie', 'Brown', 'HR', 60000.00),
(4, 'Diana', 'Prince', 'HR', 65000.00),
(5, 'Evan', 'Wright', 'Sales', 70000.00),
(6, 'Fiona', 'Gallagher', 'Sales', 90000.00);

WITH DeptSalaries AS (
    SELECT 
        department,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
)
SELECT 
    e.first_name,
    e.last_name,
    e.department,
    e.salary,
    d.average_salary
FROM employees e
JOIN DeptSalaries d ON e.department = d.department
WHERE e.salary > d.average_salary;



