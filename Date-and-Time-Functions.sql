use CompanyDB;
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


SELECT DATE_FORMAT('2026-11-04','%Y') AS result;
SELECT DATE_FORMAT('2026-11-04', '%y') AS two_digit_year;
SELECT DATE_FORMAT('2026-11-04','%m') AS result;
SELECT DATE_FORMAT('2026-11-04','%M') AS result;
SELECT DATE_FORMAT('2026-11-04','%b') AS result;
SELECT DATE_FORMAT('2026-11-04','%d') AS result;
SELECT DATE_FORMAT('2026-11-04','%D') AS result;
SELECT DATE_FORMAT('2026-11-05','%W') AS result;
SELECT DATE_FORMAT('2026-11-04','%a') AS result;
SELECT DATE_FORMAT('2026-11-04 13:30:35','%H') AS result;
SELECT DATE_FORMAT('2026-11-04 13:30:35','%h') AS result;
SELECT DATE_FORMAT('2026-11-04 13:30:35','%i') AS result;
SELECT DATE_FORMAT('2026-11-04 13:30:35','%s') AS result;
SELECT DATE_FORMAT('2026-11-04 13:30:35','%p') AS result;
SELECT DATE_FORMAT('2026-11-04 13:30:35','%A') AS result;
SELECT DATE_FORMAT('2026-11-04 9:30:35','%p') AS result;