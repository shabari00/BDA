create database my_database;
use my_database;
create table students (
id int primary key,
stud_name varchar(50),
age int,
grade varchar(10)
);
select * from students;
use database_uii;
select * from students_uii;
use my_database;
insert into students(id, stud_name, age, grade)
values (1, 'Alice', 14, '9th'),
       (2, 'william', 15, '10th'),
       (3, 'eric', 12, '7th'),
       (4, 'bob', 16, '11th'),
       (5, 'justin', 17, '12th');
select * from students;
update students
set grade = '11th'
where id = 2; 
select * from students;
select * from students where age > 14;
select * from students where age > 14 and grade = '11th';
select * from students order by id desc;
select * from students limit 2;
alter table students add column email varchar(50);
select * from students;
update students set email = 'alice@gmail.com' where id = 1;
select * from students;
select s.grade, average , avg(m.marks)as avg_marks


