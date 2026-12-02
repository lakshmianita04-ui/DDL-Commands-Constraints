create database employee;
use employee;
create table Departments(Departments_ID int primary key auto_increment ,
Departments_name varchar(40) unique not null);
create table location (Location varchar(50) unique not null,
Location_ID int primary key auto_increment);
create table Employees(
 Emp_id int primary key auto_increment,
 age int check (age>=18),
 hire_date date,
 designation varchar(40),
 gender enum ('M','F'),
 Emp_name varchar(40) not null ,
 Departments_ID int ,foreign key(Departments_ID) references
 Departments(Departments_ID),
 Location_ID int ,foreign key(Location_ID) references 
 Location(Location_ID)
);
Alter table Employees
add email_ID varchar(40)unique not null;
select * from Employees;
Alter table Employees
Modify column designation varchar(70);
Alter table Employees
Drop column Age;
Alter table Employees
rename column hire_date to date_of_joining;
rename table Departments to Departments_Info;
rename table Location to Locations;
Truncate table Employees;
drop table Employees;


use employee;
create table Departments(Departments_ID int primary key auto_increment,
Departments_name varchar(40) unique not null);
create table location (Location varchar(50) unique not null,
Location_ID int primary key auto_increment);
create table Employees(
 Emp_id int primary key auto_increment,
 age int check (age>=18),
 hire_date date default(Current_date),
 designation varchar(40),
 gender enum ('M','F'),
 Emp_name varchar(40) not null ,
 Departments_ID int ,foreign key(Departments_ID) references
 Departments(Departments_ID),
 Location_ID int ,foreign key(Location_ID) references 
 Location(Location_ID)
);