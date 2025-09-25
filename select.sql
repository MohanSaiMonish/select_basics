
CREATE DATABASE task3db;

USE task3db;


DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE employees (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  department_id INTEGER,
  salary INTEGER,          
  hire_date TEXT,         
  email TEXT,
  FOREIGN KEY (department_id) REFERENCES departments(id)
);

INSERT INTO departments (id, name) VALUES
 (1, 'Sales'),
 (2, 'Engineering'),
 (3, 'HR'),
 (4, 'Support');

INSERT INTO employees (id, name, department_id, salary, hire_date, email) VALUES
 (1, 'Asha Rao',      2, 75000, '2021-06-10', 'asha@example.com'),
 (2, 'Ravi Kumar',    1, 52000, '2020-02-20', 'ravi@example.com'),
 (3, 'Leena Singh',   3, 47000, '2019-11-01', 'leena@example.com'),
 (4, 'John Mathew',   2, 98000, '2022-03-15', 'john@example.com'),
 (5, 'Priya Sharma',  1, 61000, '2023-01-05', 'priya@example.com'),
 (6, 'Suresh Patel',  4, 40000, '2018-07-23', 'suresh@example.com'),
 (7, 'Anil Varma',    2, 63000, '2021-12-01', 'anil@example.com');

SELECT * FROM employees;

SELECT id, name, salary FROM employees;

SELECT id, name, salary FROM employees
WHERE salary > 60000;

SELECT id, name, salary, department_id FROM employees
WHERE salary > 60000 AND department_id = 2;

SELECT id, name, salary, department_id FROM employees
WHERE salary < 50000 OR department_id = 1;

SELECT id, name FROM employees
WHERE name LIKE '%a%';   

SELECT id, name, salary FROM employees
WHERE salary BETWEEN 50000 AND 70000;

SELECT id, name, salary FROM employees
ORDER BY salary ASC;   

SELECT id, name, salary FROM employees
ORDER BY salary DESC;  

SELECT id, name, salary FROM employees
ORDER BY salary DESC
LIMIT 3;

SELECT DISTINCT department_id FROM employees;

SELECT id, name, department_id FROM employees
WHERE department_id IN (1,2);

SELECT name AS employee_name, salary AS base_salary,
       salary * 1.10 AS salary_with_10pct_bonus
FROM employees
ORDER BY salary_with_10pct_bonus DESC;

SELECT e.id, e.name, e.salary, d.name AS dept_name
FROM employees e
JOIN departments d ON e.department_id = d.id
WHERE d.name = 'Sales'
  AND e.salary BETWEEN 50000 AND 70000
  AND e.name LIKE '%ri%';

SELECT id, name FROM employees; 

