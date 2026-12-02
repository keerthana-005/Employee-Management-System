use genai;

create table Employee(
employee_id int primary key,
employee_name varchar(50) not null,
age int check(age >=18),
department varchar(20) default 'not assigned',
salary int check(salary > 0),
city varchar(50),
joining_date date
);

drop table employee;
select * from employee;

INSERT INTO Employee VALUES
(101, 'Suresh', 25, 'IT', 40000, 'Chennai', '2023-01-10'),
(102, 'Priya', 24, 'HR', 30000, 'Coimbatore', '2023-03-15'),
(103, 'Santhosh', 28, 'IT', 50000, 'Chennai', '2022-06-20'),
(104, 'Divya', 26, 'Finance', 45000, 'Salem', '2023-07-12'),
(105, 'Karthik', 30, 'IT', 35000, 'Chennai', '2021-05-18'),
(106, 'Keerthana', 22, 'HR', 38000, 'Chennai', '2024-01-05'),
(107, 'Arun', 29, 'Finance', 55000, 'Madurai', '2022-09-11'),
(108, 'Nithya', 27, 'IT', 32000, 'Coimbatore', '2023-11-25'),
(109, 'Rahul', 31, 'Sales', 42000, 'Chennai', '2021-12-01'),
(110, 'Meena', 23, 'Sales', 28000, 'Salem', '2024-02-14');

select * from employee;

update employee set salary=6000 where employee_id=105;

delete from employee where employee_id=101;

select * from employee where salary>30000;
select * from employee order by salary desc;
select count(department) from employee;

select max(salary) from employee;
select avg(salary) from employee;
select max(salary) from employee;

select department,salary from employee where salary >35000;

select * from employee order by  salary desc limit 3;

select * from employee where department='it' and city='chennai';

