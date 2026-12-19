use companydb;
create table chennai_employees(
emp_id int primary key,
emp_name varchar (50),
department varchar(50),
salary int
);

select * from chennai_employees;

INSERT INTO chennai_employees VALUES
(101, 'Arun', 'IT', 45000),
(102, 'Priya', 'HR', 35000),
(103, 'Karthik', 'Sales', 40000),
(104, 'Divya', 'IT', 50000),
(105, 'Rahul', 'Finance', 42000);

CREATE TABLE bangalore_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
select *  from bangalore_employees;
INSERT INTO bangalore_employees VALUES
(103, 'karthik', 'sales', 40000),
(104, 'divya', 'it', 50000),
(106, 'Vikram', 'Sales', 45000),
(107, 'Ananya', 'Finance', 48000),
(108, 'Kiran', 'IT', 60000);

select * from chennai_employees union select * from bangalore_employees;
select emp_id,emp_name from chennai_employees union 
select emp_id,salary from bangalore_employees;

select * from chennai_employees except select * from bangalore_employees;
create view chennai_employees_view as select emp_id,department,salary from bangalore_employees;
select * from chennai_employees_view;
CREATE OR REPLACE VIEW chennai_employees_view AS
SELECT emp_id, emp_name, department, salary
FROM bangalore_employees;

alter view chennai_employees_view  as select emp_id,department,salary,emp_name from chennai_employees;
select * from  chennai_employees_view;

insert into chennai_employees_view (emp_id,emp_name,department,salary) values(210,'raja','it',45000);
select * from  chennai_employees_view;

delete from chennai_employees_view where emp_id=210;
select * from  chennai_employees_view;

update chennai_employees_view set department='aids' where emp_id=104;
select * from  chennai_employees_view;

show databases;

