-- SQL Filters Lab: AND, OR, NOT, LIKE
-- Database: organization (MariaDB)

-- Task 1: failed login attempts after business hours (after 18:00)
SELECT *
FROM log_in_attempts
WHERE login_time > '18:00' AND success = 0;

-- Task 2: login attempts on 2022-05-08 and 2022-05-09
SELECT *
FROM log_in_attempts
WHERE login_date = '2022-05-09' OR login_date = '2022-05-08';

-- Task 3: login attempts that did not originate in Mexico ('MEX' or 'MEXICO')
SELECT *
FROM log_in_attempts
WHERE NOT country LIKE 'MEX%';

-- Task 4: Marketing employees in the East building
SELECT *
FROM employees
WHERE department = 'Marketing' AND office LIKE 'East%';

-- Task 5: employees in Finance or Sales
SELECT *
FROM employees
WHERE department = 'Finance' OR department = 'Sales';

-- Task 6: employees who are not in Information Technology
SELECT *
FROM employees
WHERE NOT department = 'Information Technology';
