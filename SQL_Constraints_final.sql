create database employee;
use employee;
create table departments (department_id int primary key auto_increment, 
department_name varchar (100) unique not null);
create table locations (location_id int primary key auto_increment,
location varchar (30) unique not null);
create table employees (employee_id int primary key unique auto_increment,
employee_name varchar (50) not null,
gender enum ("M", "F"),
age int  check (age>= 18),
hire_date date default (current_date),
designation varchar (100),
salary decimal (10,2),
department_id int, foreign key (department_id) references departments (department_id),
location_id int, foreign key (location_id) references locations (location_id));
select * from departments;
select * from locations;
select * from employees;
