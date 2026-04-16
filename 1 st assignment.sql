-- DATABASE CREATION
CREATE DATABASE employee;
USE employee;

-- 1. table creation departments 
CREATE TABLE departments(department_id int, department_name varchar(100));

-- table creation location
CREATE TABLE location(location_id int, location varchar(30));

-- table creation employees
CREATE TABLE employees
			(employee_id int,
			employee_name varchar(50),
			gender enum('M','F'),
			age int,
			hire_date date,
			designation varchar(100),
			department_id int,
			location_id int,
			salary decimal(10,2));

-- 2. alter the table add new column email
ALTER TABLE employees ADD COLUMN email varchar(50);

-- modify the datatype of designation
ALTER TABLE employees MODIFY COLUMN designation varchar(200);

-- drop column age
ALTER TABLE employees DROP COLUMN age;

-- 3. rename hire_date column to date_of_joining
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_joining;

-- rename table the departments table to department_info
RENAME TABLE departments TO departments_info;

-- rename location table to locations
RENAME TABLE location TO locations;

-- 4. turcate table
TRUNCATE  TABLE employees;

-- 5. drop table
DROP TABLE employees;

-- drop database
DROP database employee;

-- CONSTRAINTS 1. recreated 
CREATE DATABASE employee;

USE employee;

CREATE TABLE employees
			(employee_id int,
			employee_name varchar(50),
			gender enum('M','F'),
			age int,
			hire_date date,
			designation varchar(100),
			department_id int,
			location_id int,
			salary decimal(10,2));
            
            
CREATE TABLE location(location_id int, location varchar(30));

CREATE TABLE departments(department_id int, department_name varchar(100));
            
-- adding primary key 2. DEPARTMENTS TABLE
ALTER TABLE departments ADD PRIMARY KEY (department_id);

-- MODIFYING department table name to not null unique
ALTER TABLE departments MODIFY department_name VARCHAR(100) NOT NULL UNIQUE;

-- adding autoincrement constraint to 3. LOCATION TABLE
ALTER TABLE location  
MODIFY location_id INT NOT NULL AUTO_INCREMENT, ADD PRIMARY KEY (location_id);

-- adding not null value for loaction
ALTER TABLE location MODIFY location VARCHAR(50) NOT NULL UNIQUE;

 -- alter employee table primary key to 4. EMPLOYEE TABLE
ALTER TABLE employees ADD PRIMARY KEY (employee_id);

-- adding unique and not null constraint
ALTER TABLE employees MODIFY employee_name VARCHAR(50) NOT NULL;

-- age must be greater than 18
ALTER TABLE employees MODIFY age INT CHECK (age<=18) ;
ALTER TABLE employees MODIFY age INT CHECK (age >= 18);

-- alter the 
ALTER TABLE employees MODIFY hire_date DATE DEFAULT (current_date);

-- alter foreign key 
ALTER TABLE employees ADD FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employees ADD FOREIGN KEY (location_id) REFERENCES location(location_id);

