CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100) );

CREATE TABLE Location (
   location_id INT PRIMARY KEY,
 location    VARCHAR(30) );

CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender        ENUM('M','F'),
    age           INT,
    hire_date     DATE,
    designation   VARCHAR(100),
    department_id INT,
    location_id   INT,
    salary        DECIMAL(10,2) );
Use Employees;
Alter Table Employees Add Column Email varchar(100);
Alter Table Employees Modify Column designation Varchar(200);
Alter table Employees Drop column Age;
Alter Table Employees Rename Column hire_date to date_of_joining;
Rename	Table departments to departments_Info;
Rename Table Location to Locations;
Use employee;
show tables;
truncate Table Employees;
Drop Table Employees;
Drop database employee;
use employee;
Drop database employee;
create table Department( 
  department_id INT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL
 );
 create Table Location(
 Location_id INT auto_increment,
 Location Varchar(30)
 );
 create table Employees (
 Employee_id Int primary key,
 Employee_name varchar(50) NOT NULL,
 gender ENUM('M','F'),
 Age INT,
 constraint check (age >=18)
 );


		







