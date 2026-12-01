# MySQL-Assignment-1-DDL-Commands-Constraints
 DDL Commands &amp; Constraints
A) Table Creation (CREATE): To create a database named “employee” and tables: Departments , Location  & Employees :- 
Step 1.	Click on new script – then type code: create database employee; - run
Step 2.	use employee;- run
Step 3.	create table Department(department_id int primary key, department_name varchar (100) not null);- run
Step 4.	create table Location (location_id int primary key, location varchar (30));- run
Step 5.	create table Employees (employee_id int Primary key, employee_name varchar (50) not null, gender enum("M","F"), age int, hire_date date, designation varchar (100), salary decimal(10,2) , department_id int, foreign key (department_id) references Department (department_id), location_id int, foreign key (location_id) references Location (location_id));

B) Table Alteration (ALTER):
⦿ Add a new column named "email" to the Employees table to store employee email addresses:-
Code:- alter table Employees add email varchar (100); then run
⦿ Modify the data type of the "designation" column in the Employees table to support a wider range of values. 
Code:- alter table Employees modify designation varchar (150); then run
⦿ Drop the “age” column from the Employees table:- 
Code:- alter table Employees drop column age; then run
⦿ Rename the “hire_date” column to “date_of_joining”:-
Code:- alter table Employees rename column hire_date to date_of_joining; then run

C) Table Renaming (RENAME): 
⦿ Rename the "Departments" table to "Departments_Info". 
Code:-rename table Department to Departments_Info; then run
⦿ Rename the "Location" table to "Locations". 
Code:-rename table Location to Locations; then run

D) Table Truncation (TRUNCATE): to truncate the Employees table. 
Code:-truncate table Employees; then run

E) Database & Table Dropping (DROP): to drop the Employees table and then the “employee” database. 
Code:- drop database employee; then run

Constraints : 
Database Recreation: 
⦿ Drop the 'employee' database if it exists and recreate it using the provided schema, ensuring that all tables are created with the appropriate constraints as instructed. 
create database employee; then run
use employee; then run
create table departments (department_id int primary key auto_increment, department_name varchar (100) unique not null); then run
create table locations (location_id int primary key auto_increment, location varchar (30) unique not null); then run
create table employees (employee_id int primary key unique auto_increment,
employee_name varchar (50) not null, gender enum ("M", "F"), age int  check (age>= 18),
hire_date date default (current_date), designation varchar (100), salary decimal (10,2),
department_id int, foreign key (department_id) references departments (department_id),
location_id int, foreign key (location_id) references locations (location_id)); then run

select * from departments; then run
select * from locations; then run
select * from employees; then run





