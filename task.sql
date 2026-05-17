create database task;

use task;

create table  employees(emp_id int primary key,
emp_name varchar(22),
department varchar (25),
salary decimal (10,2),
experience int ,
city varchar (15),
project_name varchar(15),
project_status varchar(15)
);

select * from employees;


insert into employees values (101,'Amit','IT',60000,3,'nagpur','Alpha','completed');
insert into employees values (102,'sneha','HR','45000','2','pune','beta','ongoing');




update employees 
set salary = 70000
where emp_id = 101;



update employees 
set project_status = 'Completed' 
where project_name = 'beta';


delete from employees 
where emp_id = 109;

select * from employees;

select * from employees
where salary > 70000;

select * from employees 
where city = 'nagpur';
 

select department, count(*)  from employees 
group by department;

select city, AVG(salary) as avg_salary from employees group by city;

select top(3) * from employees 
order by salary asc;

select * from employees where project_status = 'Completed' and experience >4; 


select * from employees where department != 'hr';
