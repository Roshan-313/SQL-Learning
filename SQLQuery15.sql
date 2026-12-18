USE [lms]
GO

INSERT INTO [dbo].[Students]
           ([StudentId]
           ,[StudentName]
           ,[CGPA]
           ,[PhoneNumber]
           ,[EmailID])
     VALUES(101,'Roshan',7.0,'6363362433','abcd@gmail.com');

SELECT * FROM Students;

INSERT INTO [dbo].[Students]
           ([StudentId]
           ,[StudentName]
           ,[CGPA]
           ,[PhoneNumber]
           ,[EmailID])
     VALUES(102,'virat',8.0,'6363362435','abcde@gmail.com');
SELECT * FROM Students;

INSERT INTO Students
VALUES(103,'Siraj',9.0,'7349337567','abcdef@gamil.com');
INSERT INTO Students
VALUES(104,'Shami',8.5,'7349337587','abcdef@gamil.com');
INSERT INTO Students
VALUES(105,'Bhuvi',7.5,'7483337567','abcdef@gamil.com');

select * from Students;

insert into Certificate
values(1,101,'2026-12-15 00:00:00.000');

insert into Certificate
values(1,102,'2026-12-14 00:00:00.000');

insert into Certificate
values(1,103,'2026-12-13 00:00:00.000');

insert into Certificate
values(1,101,'2026-12-15 00:00:00.000');

select * from Certificate;

delete from Certificate where StudentID= '1';

insert into Certificate
values
    (101,1,'2026-12-15 00:00.000'),
    (102,2,'2026-12-15 00:00.000'),
    (103,3,'2026-12-15 00:00.000'),
    (104,4,'2026-12-15 00:00.000')

select * from Students;
select * from Certificate;





