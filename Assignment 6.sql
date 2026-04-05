create database studentz;
use studentz;
show tables;

CREATE TABLE student_data (
    student_id INT,
    student_name VARCHAR(50),
    course VARCHAR(50),
    trainer VARCHAR(50)
);

select * from student_data;
 student_id int primary key auto_increment,
insert into student_data(student_id,student_name,course,trainer) values (821,'Vijay','BA','Hari');
insert into student_data(student_id,student_name,course,trainer) values (822,'ajith','BA','Praveen');
insert into student_data(student_id,student_name,course,trainer) values (823,'rajini','DS','Sakthi');
insert into student_data(student_id,student_name,course,trainer) values (824,'kamal','Testing','selva');

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

INSERT INTO student VALUES
(821, 'vijay'),
(822, 'praveen'),
(823, 'sakthi'),
(824, 'selva');

CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    trainer VARCHAR(50)
);

INSERT INTO course VALUES
(821, 'ba', 'hari'),
(822, 'ba', 'hari'),
(823, 'ds', 'sakthi'),
(824, 'testing', 'selva');

SELECT s.student_name, c.course_name, c.trainer
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id;

select * from student_data;


Drop table student_data;

#2

#INNER JOIN
SELECT columns
FROM table1
INNER JOIN table2
ON table1.column = table2.column;

#left join

SELECT columns
FROM table1
LEFT JOIN table2
ON table1.column = table2.column;

#right join

SELECT columns
FROM table1
RIGHT JOIN table2
ON table1.column = table2.column;

#full join

SELECT columns
FROM table1
FULL OUTER JOIN table2
ON table1.column = table2.column;

#cross join

SELECT columns
FROM table1
CROSS JOIN table2;

#self join
SELECT a.column, b.column
FROM table a
JOIN table b
ON a.common_column = b.common_column;
