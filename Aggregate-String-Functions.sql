create database CompanyDB;
use CompanyDB;
show tables;
desc emp;

create table Employees(
Employee_ID int,
Employee_Name varchar(50),
Age int,
Department varchar(30),
Salary decimal(10,2),
email varchar(50) default 'keerthi@gmail.com'
);

select * from Emp;
insert into Employees (employee_id,employee_name,age,department,salary)values (101,'keerthi',21,'AIDS',20000.0);
insert into  Employees (employee_id,employee_name,age,department,salary)values (102,'prabu',23,'bca',23000.0);
insert into Employees(employee_id,employee_name,age,department,salary) values(104,'sona', 24,'it',25000.0);
insert into Employees values(105,'pooja', 22,'cybersecurity',26000.0,'pooja@gmail.com');
insert into Employees values(103,'vishwa', 26,'ece',27000.0,'vishwa@gmail.com');
insert into Emp values(106,'hari', 26,'ece',27000.0,5600);

select * from Employees;
desc employees;

alter table employees rename column employee_id to emp_id;

select * from e_name;
alter table employees modify salary decimal (10,2);

alter table emp rename employee;
alter table employees add emi decimal(10,2);


alter table employees change  employee_name emp_name varchar(50);
alter table employees rename column department to dep;

alter table employees drop column email;

alter table employees rename to e_name;

rename table e_name to emp;

select * from emp where salary >23000;
update  emp set salary =40000 where emp_id=103;
select * from emp;


select salary,dep from emp order by salary desc;
delete from emp where emp_id=105;

select count(salary) from emp;

select * from emp where salary ;
select  dep, count(*) as emp_id from emp group by dep; 

select dep, count(*) as emp_id from emp group by dep having count(*)>=2;
select dep, avg(salary) as emp_id from emp group by dep having avg(salary)>=20000;

select dep, sum(salary) as emp_id from emp group by dep having sum(salary);
select dep,min(salary) as emp_id from emp group by dep having min(salary);


select upper('data science') as result;
select upper(emp_id) as result from emp;   # as temporavary ya use pandra data name


select length(salary) as result from emp;

select concat(emp_id,' ',dep) as result from emp;

select substring(emp_name, 1,5) as result from emp;

select left (emp_name,2) as result from emp;

select right(emp_name,4) as result from emp;

select trim(emp_name) as result from emp;

select ltrim(emp_name) as result from emp;
select Rtrim(emp_name) as result from emp;

select replace(emp_name,'keerthi','vishwa') as result from emp;

select reverse(emp_name) as result from emp where emp_id=102;

select repeat(emp_name,3) as result from emp;

select insert(emp_name,2,2,'i love python') as result from emp;

select locate ('k',emp_name) as result from emp;

select lpad(emp_name,6,'*') as result from emp;
select rpad(emp_name,6,'*') as result from emp;

select concat('hello',space(2),'world')as result;

select format(123445.677,4) as result;





select week('2026-11-04') as result;
select dayofweek('2026-17-07')as result;
select weekday('2026-11-04')as result;
select date('2026-11-04 13:30:35') as result;
select time('2026-11-04 13:30:35') as result;
select datediff('2026-12-05','2026-12-10')as result;

select current_date() as result;
select current_year() as result;
select year('2026-11-04') as result;
select month('2026-11-04') as result;
select day('2026-11-04') as result;

select timediff('18:00:00','09:00:00')as result;
select date_add('2026-11-04',interval 10 day) as result;
select date_add('2026-11-04',interval 2 month);
select date_add('2026-11-04',interval 1 year);
select date_sub('2026-11-04',interval 10 day) as result;
select adddate('2026-11-04',5) as result;
select subdate('2026-11-04',5) as result;
select last_day('2026-11-04')as result;
select STR_TO_DATE('04-11-2026','%d-%m-%y')as result;
select date_format('2026-11-04','%m-%y') as result;
select date_format('2026-11-04','%m') as result;
select date_format('2026-11-04','%d-%m-%y') as result;

select extract(year from '2026-11-04') as result;
select extract(month from '2026-11-04') as result;
select extract(day from '2026-11-04') as result;
select extract(quarter from '2026-11-04') as result;

select makedate(2026,100) as result;


SELECT four_digit_year('2026-11-04', '%Y') AS result;

SELECT DATE_FORMAT('2026-11-04', '%y') AS two_digit_year;



