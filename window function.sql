create database CompanyDB;
use CompanyDB;

create table Employees(
Employee_ID int,
Employee_Name varchar(50),
Department varchar(30),
Salary decimal(10.2),
city varchar(30),
joining_date date,
email varchar(100),
mark int
);

insert into Employees values (101,'keerthi','AIDS',20000,'chennai','202');
insert into  Employees values (102,'prabu',23,'bca',23000.0);
insert into Employees values(104,'sona', 24,'it',25000.0);
insert into Employees values(105,'pooja', 22,'cybersecurity',26000.0);
insert into Employees values(103,'vishwa', 26,'ece',27000.0);
select * from Employees;




select avg(salary) from employees;
select employee_name, department, avg(salary) over(partition by department)
 as dept_avg from employees;
 select employee_name,salary,max(salary) over() as max_salary from employees;
 
 
 select employee_name,department, sum(salary) over(partition by department) 
 as sum_total from employees order by salary desc;
 
select employee_name,department,salary,row_number() over(order by salary asc) as max_salary from employees;
select employee_name,department,salary,row_number() over(order by salary desc) as max_salary from employees;
    
select employee_name,department,salary,row_number() over(partition by department order by salary desc) as max_salary from employees;

select employee_name,department,mark,rank() 
over(order by salary desc) 
as ranking from employees;

select employee_name,department,mark,dense_rank() 
over(order by salary desc) 
as ranking from employees;

select employee_name,department,mark,ntile(3) 
over(order by salary desc) 
as ds from employees;

select employee_name,department,salary,lag(salary) 
over(order by salary desc) 
as previes from employees;

select employee_name,department,salary,lead(salary) 
over(order by salary desc) 
as previes from employees;

select employee_name,department,salary,first_value(salary) 
over(partition by department order by salary desc) 
as fst from employees;

select employee_name,department,salary,last_value(salary) 
over(partition by department order by salary desc) 
as slt from employees;#(work agathu)

select employee_name,department,salary,last_value(salary) 
over(partition by department
 order by salary desc rows between unbounded  preceding and  
 unbounded following) 
as fst from employees;