CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students1 (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(30),
    Marks INT,
    City VARCHAR(30),
    CourseFee INT
);

INSERT INTO Students1 VALUES
(1, 'Ashina.M', 22, 'Female', 'Computer Science', 85, 'Calicut', 25000),
(2, 'Fuaad Saneen S', 21, 'Male', 'Commerce', 78, 'Calicut', 20000),
(3, 'ARDRA A.P', 21, 'Female', 'Computer Science', 65, 'Thrissur', 25000),
(4, 'MUHAMMED SHEMIL', 20, 'Male', 'Mathematics', 92, 'Calicut', 18000),
(5, 'Fathimath Hadiya PM', 22, 'Female', 'Commerce', 55, 'Calicut', 20000),
(6, 'Fazim.p', 21, 'Male', 'Computer Science', 88, 'Kannur', 25000),
(7, 'ANCHANA K S', 21, 'Female', 'Mathematics', 72, 'Thrissur', 18000),
(8, 'Aswathi Mahesh', 22, 'Female', 'Commerce', 95, 'Kannur', 20000),
(9, 'Muhammad Adhil', 23, 'Male', 'Computer Science', 45, 'Calicut', 25000),
(10, 'Rinshan', 20, 'Male', 'Mathematics', 81, 'Calicut', 18000),
(11, 'Shibila Latheef', 21, 'Female', 'Commerce', 68, 'Kannur', 20000),
(12, 'Hajira Ismail', 22, 'Female', 'Computer Science', 90, 'Thrissur', 25000),
(13, 'Muhammed Shafeeq', 22, 'Male', 'Mathematics', 76, 'Calicut', 18000),
(14, 'Ziya Fathima', 21, 'Female', 'Commerce', 83, 'Kannur', 20000),
(15, 'Shadha Shamseer', 23, 'Female', 'Computer Science', 59, 'Kannur', 25000);


#Part A – Basic SELECT
#1. Display all the records from the Students table.
select * from students1;
#2. Display only the names of all students.
select studentname from students1;
#3. Display the StudentName and Age of all students.
select studentname,age from students1;
#4. Display the StudentName and Department of all students.
select studentname,department from students1;
#5. Display the StudentName, City and Marks of all students.
select studentname,city,marks from students1;
#6. Display the StudentName and CourseFee of all students.
select studentname,coursefee from students1;
#Part B – Simple WHERE Filtering
#7. Display all students who belong to the Computer Science department.
select * from students1 where department = "computer science";
#8. Display students who are from Kochi.
select * from students1 where city = "kochi";
#9. Display students who scored more than 80 marks.
select * from students1 where marks>80;
#10. Display students whose age is 22.
select * from students1 where  age=22;
#11. Display students who belong to the Commerce department.
select *from students1 where department = "commerce";
#12. Display students who scored less than 60 marks.
select* from students1 where marks<60;
#13. Display students who are from Calicut.
select * from students1 where city = "calicut";
#14. Display students whose course fee is 25,000.
select * from students1 where coursefee =25000;
#Part C – Selecting Specific Columns with WHERE
#15. Display only StudentName and Marks of students who scored more than 75.
select studentname,marks from students1 where marks>75;
#16. Display StudentName and City of students who are from Kochi.
select studentname,city from students1 where city="kochi";
#17. Display StudentName and Age of students who are older than 21.
select studentname,age from students1 where age>21;
#18. Display StudentName and Department of students who belong to Mathematics.
select studentname,department from students1 where department= "mathematics";
#19. Display StudentName and CourseFee of students whose course fee is 20,000.
select studentname,coursefee from students1 where coursefee = 20000;
#20. Display StudentName and Marks of students who scored less than 70.
select studentname,marks from students1 where marks<70;
#21. Display StudentName, Department and Marks of students who belong to Computer Science.
select studentname,marks,department from students1 where department ="computer science";

#Part D – Multiple Conditions (AND / OR)
#22. Display students who belong to Computer Science and scored more than 80 marks.
select studentname,department from students1 where department = "computer science" and marks>80;
#23. Display students who are from Kochi and are older than 21.

#24. Display female students who scored more than 85 marks.
#25. Display students who belong to Commerce or Mathematics.
#26. Display students who scored more than 80 marks and are from Thrissur.
#27. Display male students who belong to Computer Science.
#28. Display students who are from Calicut or Kannur.
#29. Display students whose age is greater than 21 and marks are less than 80.
#30. Display female students who are from Kochi or Thrissur.

#Display the students who scored more than the average marks of all students.
select * from students1 where marks>(select avg(marks) from students1);
#Display the students whose age is greater than the average age of all students.
select * from students1 where age >(select avg(age) from students1);
#Display the students who pay a course fee equal to the highest course fee.
select * from students1 where coursefee =(select max(coursefee) from students1);
#Display the students who are from the same city as 'Muhammad Adhil'.
select * from students1 where city =(select city from students1 where studentname = "Muhammad Adhil");