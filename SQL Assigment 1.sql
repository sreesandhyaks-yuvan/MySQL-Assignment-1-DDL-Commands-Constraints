create database employee;
use employee;
create table Department(department_id int primary key, department_name varchar (100) not null);
create table Location (location_id int primary key, location varchar (30));
create table Employees (employee_id int Primary key, employee_name varchar (50) not null, gender enum("M","F"), 
age int, hire_date date, designation varchar (100), salary decimal(10,2) , department_id int, foreign key (department_id) references Department (department_id),
location_id int, foreign key (location_id) references Location (location_id));
alter table Employees add email varchar (100);
alter table Employees modify designation varchar (150);
alter table Employees drop column age;
alter table Employees rename column hire_date to date_of_joining;
Select * from Employees;
rename table Department to Departments_Info;
rename table Location to Locations;
truncate table Employees;
drop database employee;