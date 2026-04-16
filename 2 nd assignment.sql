use employee;

-- INSERT VALUES TO DEPARTMENT TABLE
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

SELECT * FROM departments;

-- INSERT INTO LOCATION 
INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

SELECT * FROM location;

-- INSERT INTO employees table
INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

SELECT * FROM employees;

-- distinct salry from employees 
SELECT DISTINCT salary from employees;

-- alias function
SELECT age AS Employee_Age FROM employees;

SELECT salary  AS Employee_Salary FROM employees;

-- where clause
SELECT *
FROM employees
WHERE salary > 50000
AND hire_date < '2016-01-01';

-- update query 
SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

-- sorting and ordering 
SELECT * FROM employees 
ORDER BY department_id , salary DESC;

-- limit 5 records 
SELECT * FROM employees WHERE YEAR(hire_date) = '2018'
LIMIT 5;

-- aggregate functions 
SELECT SUM(salary) FROM employees
WHERE designation LIKE '%Finance%';

-- minimum age
SELECT MIN(age) FROM employees;

-- having clause
SELECT 
  department_id, COUNT(*) AS employee_count FROM employees 
GROUP BY department_id
HAVING employee_count < 3 ORDER BY employee_count DESC;

-- Find locations with female employees whose average age is below 30.
SELECT 
   location_id,ROUND(AVG(age),2) AS Location_AVG_below_30 FROM employees 
WHERE gender='F'
GROUP BY location_id 
HAVING AVG(age)<30;

-- inner join
SELECT 
    employees.employee_name, 
    employees.designation, 
    departments.department_name 
from departments
INNER JOIN employees
ON departments.department_id = employees.department_id;

-- left join
SELECT 
     departments.department_name,
     COUNT(employees.employee_id) AS total_employees
FROM departments 
LEFT JOIN employees 
ON departments.department_id = employees.department_id
GROUP BY departments.department_name;

-- RIGHT JOIN
SELECT
    location.location,
	employees.employee_name
FROM location
RIGHT JOIN employees
ON location.location_id = employees.location_id;

-- CROSS JOIN
SELECT 
    departments.department_name,
    location.location
FROM departments
CROSS JOIN location;

-- SELF JOIN
SELECT 
    e1.employee_name AS employee_1,
    e2.employee_name AS employee_2
FROM employees e1
JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;

-- WINDOWS FUNTION

-- RANK
SELECT 
    employee_id,
    employee_name,
    salary,
    RANK() OVER (ORDER BY salary DESC)
    AS salary_rank
FROM employees;

-- DENSE RANK
SELECT 
		e.employee_ID,
		e.employee_name,
		e.salary,
		d.department_ID,
		d.department_Name,
DENSE_RANK() OVER (PARTITION BY d.department_Name ORDER BY e.salary DESC)
AS salary_status
FROM employees e
JOIN departments d
on e.deratment_id = d.department_id;

-- partion function

SELECT 
    d.department_name,
    SUM(e.salary) OVER (
        PARTITION BY d.department_name 
        ORDER BY e.salary
    ) AS total_department_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;