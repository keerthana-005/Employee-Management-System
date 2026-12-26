use companydb;
create table tcl(
id int,
name varchar(50),
salary int);
insert into tcl values(1,'keerthi',40000),
(2,'vishwa',60000),(3,'saru',80000),(4,'janani',50000);
select * from tcl;

start transaction;
update tcl set salary=230000 where id=4;
select * from tcl;
rollback;


update tcl set salary=25000 where id=2;
select * from tcl;
 
commit;

update tcl set salary=2000 where id=2;
savepoint s2;
update tcl set salary=3000 where id=3;
savepoint s3;
update tcl set salary=4000 where id=4;
savepoint s4;

drop table tcl;
rollback to savepoint s2;


lock table tcl read;

update tcl set salary=30000 where id=2;

lock table tcl write;
unlock tables;
#before giving permission  we want to craete a database user

create user'student'@'localhost' identified by 'keerthankeethi@gmail.com';
show tables;
# grant is used to provide permission to a user perform specific operation on a databse or a table
grant select on companydb.tcl to 'student'@'localhost';
revoke select on companydb.tcl from 'student'@'localhost';
show grants for 'student'@'localhost';