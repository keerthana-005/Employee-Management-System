use complanydb;
CREATE TABLE Departments ( 
dept_id INT PRIMARY KEY,
 dept_name VARCHAR(50) ); 
 
 INSERT INTO Departments VALUES (1, 'HR'), (2, 'IT'),
 (3, 'Sales'), (4, 'Finance'), (5, 'Marketing'); 
 
 drop table employees_hierarchy;
 CREATE TABLE Employees_hierarchy ( emp_id INT PRIMARY KEY, 
 emp_name VARCHAR(50), salary INT, dept_id INT,
 manager_id INT, experience INT, city VARCHAR(50) );
 
 INSERT INTO Employees_hierarchy VALUES (101, 'Arun', 50000, 2,  NULL, 5, 'Chennai'),
 (102, 'Priya', 60000, 2, 101, 7, 'Bangalore'), 
 (103, 'Kumar', 35000, 1, 101, 3, 'Chennai'), (104, 'Divya', 75000, 3,  NULL, 8, 'Mumbai'), (105, 'Ravi', 45000, 3, 104, 4, 'Chennai'), (106, 'Sneha', 80000, 4,  NULL, 9, 'Bangalore'), (107, 'Vijay', 55000, 2, 101, 6, 'Mumbai'), (108, 'Meena', 40000, 1, 103, 2, 'Chennai'), (109, 'Ajay', 65000, 4, 106, 7, 'Mumbai'),
 (110, 'Nisha', 30000, 5,  NULL, 1, 'Bangalore'); 
 
 
with recursive employee_cte as(
select emp_id,emp_name,manager_id,
1 as level
from employee_hierarchy where manager_id is null
union all

select e.emp_id,e.emp_name,e.manager_id,
c.level+1
from employee_hierarchy e
join employee_cte e
on e.manager_id = c.emp_id
)
select * from employee_cte;

