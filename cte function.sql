/* find emp*/
select salary from employees where salary;
use companydb;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT
);
drop table employees;

INSERT INTO employees
(emp_id, emp_name, department, salary, experience)
VALUES
(101, 'Arun', 'IT', 60000, 3),
(102, 'Priya', 'HR', 45000, 2),
(103, 'Karthik', 'IT', 75000, 5),
(104, 'Divya', 'Finance', 55000, 4),
(105, 'Suresh', 'HR', 40000, 1),
(106, 'Meena', 'Finance', 80000, 6),
(107, 'Rahul', 'IT', 50000, 2),
(108, 'Anitha', 'Finance', 65000, 3);

select * from employees;

with employee_cte as(
select emp_id,emp_name,salary
from employees
where salary > 50000
)
select * from employee_cte;

with employee_cte as(
select emp_id,emp_name,avg(salary)
from employees
group by emp_id,emp_name
order by salary
)
select * from employee_cte;

with employee_cte as(
select emp_name,emp_id,salary
from employees where salary >(select avg(salary) from employees)
)
select * from employee_cte;

select avg(salary)as avg;

select avg(salary) as avg_total from employees; 
select emp_name,emp_id,salary from employees
where avg_total >(select avg(salary)from employee);


/*multple cte*/;

WITH CTE1 AS (
    SELECT *
    FROM employees
),
CTE2 AS (
    SELECT
        department,
        AVG(salary) AS avg_salary
    FROM CTE1
    GROUP BY department
)
SELECT
    e.emp_name,
    e.department,
    e.salary,
    c.avg_salary
FROM CTE1 e
JOIN CTE2 c
ON e.department = c.department
WHERE e.salary > c.avg_salary;

