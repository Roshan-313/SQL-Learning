/* =====================================================================
   01. SELECT
   Columns, *, aliases (AS), calculated columns, joining text (+ and CONCAT)
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE lru;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] The principal wants to see the complete Departments table, with every column.
--     Table: Departments
select * from Departments;

-- Q2. [Simple] The exam cell needs a list of all students showing only StudentId, FirstName, LastName and Email.
--     Table: Students
select studentid , firstname ,lastname ,email from Students;


-- Q3. [Simple] HR wants each teacher's FirstName, LastName, Designation and Salary.
--     Table: Teachers
select firstname, lastname, designation , salary from Teachers;

-- Q4. [Simple] Show each teacher's FirstName and ExperienceYears. Display the ExperienceYears column
--     with the heading [Experience (Years)].
--     Table: Teachers
select firstname, experienceyears as [Experience(Years)] from teachers;

-- Q5. [Medium] Salary is stored per month. Show each teacher's FirstName, LastName, monthly Salary,
--     and the yearly salary in a column called AnnualSalary.
--     Table: Teachers
select firstname, lastname ,salary as [Monthly Salary] , 12 * salary as [AnnualSalary] from teachers

-- Q6. [Medium] For the college magazine, show each department's DeptCode, DeptName, and how many years
--     old the department is in 2026, in a column called YearsOld.
--     Table: Departments
select deptcode, deptname,2026 - Establishedyear as [YearsOld] from Departments

-- Q7. [Medium] The attendance register lists names as LastName, a comma, then FirstName
--     (for example: Sharma, Rahul). Show every student's name this way in a column called RegisterName.
--     Table: Students
select lastname+ ',' + firstname as RegisterName from Students

-- Q8. [Complex] HR is planning a 10% raise. Show each teacher's FirstName, current Salary, the raise amount
--     in a column called Raise, and the salary after the raise in a column called NewSalary.
--     Table: Teachers
select firstname,salary as CurrentSalary , salary * 0.10 as Raise ,(salary * 0.10) + salary as NewSalary from Teachers

-- Q9. [Complex] Every student needs an ID card code like STU-1001 (the text STU- followed by the StudentId).
--     Show StudentId, FirstName and the code in a column called IdCardCode.
--     First try it with + and read the error message. Then use CONCAT.
--     Table: Students
select  concat('STU'+ '-' ,studentid) as IdCardCode from Students

-- Q10. [Complex] The office wants a phone list of students in the form  Faizan: 6542606599.
--      Build it twice: once with + in a column called PhoneList1, and once with CONCAT
--      in a column called PhoneList2. Look at students who have no phone number.
--      What is different between the two columns, and why?
--      Table: Students
select firstname + ' : ' + phone as PhoneList1, concat(firstname,' : ',phone) as PhoneList2 from students


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show every column of the Teachers table.
--      Table: Teachers
select * from Teachers;

-- HW2. [Simple] The transport office needs each student's FirstName, LastName, City and State.
--      Table: Students
select firstname,lastname,city,state from Students

-- HW3. [Simple] Show each department's DeptName and the Block it is located in.
--      Table: Departments
select deptname,block from Departments

-- HW4. [Simple] Show each student's StudentId, FirstName, AdmissionYear and AdmissionType.
--      Table: Students
select studentid,firstname,admissionyear,admissiontype from Students

-- HW5. [Simple] Show each teacher's FirstName and Phone. Display the Phone column with the heading [Contact Number].
--      Table: Teachers
select firstname , phone as [Contact+' '+No] from Teachers

-- HW6. [Medium] Fees are paid in two equal parts, one per semester. Show each student's FirstName, FeesPaid,
--      and the amount per semester in a column called FeesPerSemester.
--      Table: Students
select firstname, feespaid , feespaid / 2 as FeesPerSemester from Students

-- HW7. [Medium] Show each teacher's FirstName, ExperienceYears, and their experience in months
--      in a column called ExperienceMonths.
--      Table: Teachers
select firstname , experienceyears, 12 * experienceyears as ExperienceMonths from Teachers

-- HW8. [Medium] A BE degree takes 4 years. Show each student's FirstName, AdmissionYear, and the year
--      they are expected to graduate in a column called GraduationYear.
--      Table: Students
select firstname , admissionyear, admissionyear + 4 as GraduationYear from Students

-- HW9. [Medium] Show each teacher's full name (first name, a space, last name) in one column called
--      TeacherName, along with their Designation.
--      Table: Teachers
select firstname+ ' ' + lastname as TeacherName , designation from Teachers

-- HW10. [Medium] For the notice board, show every department in one column called Department,
--       in the form  CSE - Computer Science and Engineering.
--       Table: Departments
select deptcode+ ' - ' + deptname as Department from Departments

-- HW11. [Medium] Show each student's FirstName and LastName, and one column called Location
--       in the form  Mysuru, Karnataka.
--       Table: Students
select firstname , lastname , city+ ', ' +state as Location from Students

-- HW12. [Medium] A month has 26 working days. Show each teacher's FirstName, monthly Salary, and the
--       salary per working day in a column called DailySalary.salar
--       Table: Teachers
select firstname , salary as MonthlySalary, salary / 26 as DailySalary from Teachers

-- HW13. [Medium] House rent allowance (HRA) is 20% of the monthly salary. Show each teacher's FirstName,
--       Salary, the HRA amount in a column called HRA, and Salary plus HRA in a column called GrossSalary.
--       Table: Teachers
select firstname , salary, salary * 0.20 as HRA , salary + (salary * 0.20) as GrossSalary from Teachers

-- HW14. [Medium] Next year every student gets a 10% fee concession. Show each student's FirstName,
--       FeesPaid this year, and the fee after the concession in a column called NextYearFees.
--       Table: Students
select firstname , feespaid ,feespaid * 0.10 as ConcessionFess, feespaid - (feespaid * 0.10) as NextYearFees from Students

-- HW15. [Medium] Show each student's FirstName, LastName and Email with the headings
--       [First Name], [Last Name] and [Email ID].
--       Table: Students
select firstname as [First Name] ,lastname as [Last Name] ,email as [Email ID] from Students

-- HW16. [Complex] Make an email "To" line for every teacher in the form
--       Lakshmi Iyer <lakshmi.iyer@faculty.example.edu>  in a column called EmailTo.
--       Table: Teachers
select firstname+ ' ' +lastname+ ' <' +email+ '>' as EmailTo from Teachers

-- HW17. [Complex] Convert CGPA to a percentage with the formula  (CGPA - 0.75) x 10.
--       Show each student's FirstName, CGPA and the result in a column called Percentage.
--       Why is Percentage empty (NULL) for some students?
--       Table: Students
select firstname , cgpa , cgpa * 10 as Percentage from Students

-- HW18. [Complex] Every teacher needs a staff code like T-101 (the text T- followed by the TeacherId).
--       Show TeacherId, FirstName and the code in a column called StaffCode.
--       Table: Teachers
select teacherid , firstname , concat('T' + ' - ' , teacherid) as  StaffCode from teachers

-- HW19. [Complex] Write one sentence per teacher in a column called JoiningInfo, like:
--       Lakshmi Iyer joined on 2001-08-01
--       Table: Teachers
select concat(firstname+ ' ' + lastname+ ' '+ 'joined ' + 'on ' , joiningdate) as JoiningInfo from Teachers

-- HW20. [Complex] Make a one-line summary for every student in a column called Summary, like:
--       Faizan Gupta - 2023 batch - CGPA 8.42
--       (First-year students have no CGPA yet, so nothing will appear after the word CGPA for them.)
--       Table: Students
select concat(firstname+ ' ' +lastname+ ' - ' , admissionyear , ' batch ' , ' - ' ,' CGPA ' ,cgpa)
as Summary from Students
