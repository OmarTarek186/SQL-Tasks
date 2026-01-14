use Company

-- **Day (2)**

--Display all the employees Data.
Select * from Employee

--Display the employee First name, last name, Salary and Department number.
Select Fname,Lname,Salary,Dno
from Employee

--Display all the projects names, locations and the department which is responsible 
Select Pname,Plocation,Dnum
from Project

--If you know that the company policy is to pay an annual commission for each employee with specific percent equals 10% of his/her annual salary .Display each employee full name and his annual commission in an ANNUAL COMM column (alias)
Select Fname + '' + Lname as [Full Name] , (12*Salary)*.10 as [ANNUAL COMM] 
from Employee

--Display the employees Id, name who earns more than 1000 LE monthly.
Select SSN, Fname + ' ' + Lname as Name
from Employee
Where Salary > 1000

--Display the employees Id, name who earns more than 10000 LE annually.
Select SSN, Fname + '' + Lname as Name
from Employee
Where (Salary*12) > 10000

--Display the names and salaries of the female employees 
Select Fname + ' ' + Lname as Name
from Employee
Where Sex = 'F'

--Display each department id, name which managed by a manager with id equals 968574
Select Dnumber,Dname
From Department
Where Mgrssn = 968574

--Dispaly the ids, names and locations of  the pojects which controled with department 10.
Select Pnumber,Pname,Plocation
from Project
Where Dnum = 10

------------------------------------------------------------------------------------------
--**Day (3)**

--Display the Department id, name and id and the name of its manager.
Select D.Dnumber,D.Dname,E.SSN,E.Fname + '' + E.Lname as Name
from Employee E, Department D
Where E.SSN = D.Mgrssn

--Display the name of the departments and the name of the projects under its control
Select D.Dname,P.Pname
from Department D , Project P
Where D.Dnumber = P.Dnum

--Display the full data about all the dependence associated with the name of the employee they depend on him/her.
Select E.Fname +''+E.Lname ,D.*
From Employee E, Dependent D
Where E.SSN = D.Essn

--Display the Id, name and location of the projects in Cairo or Alex city.
Select *
from Project
Where Plocation in ('Cairo' ,'Alex')

--Display the Projects full data of the projects with a name starts with "a" letter.
Select *
from Project
Where Pname Like 'a%' 

--display all the employees in department 30 whose salary from 1000 to 2000 LE monthly
Select * 
from Employee
Where Dno = 30 and Salary between 1000 and 2000 

--Retrieve the names of all employees in department 10 who works more than or equal10 hours per week on "AL Rabwah" project.
Select E.Fname+''+E.Lname AS Name
From Employee E inner join Works_on W
on E.SSN = W.Essn and E.Dno = 10 and W.Hours >= 10   
inner join 
Project P
on P.pnumber = W.Pno and  p.pname = 'Al Rabwah'

--Find the names of the employees who directly supervised with Kamel Mohamed.
Select X.Fname+''+X.Lname , Y.Fname +''+Y.Lname as Supervisor
from Employee X , Employee Y  
Where Y.SSN = X.Superssn and Y.Fname = 'Kamel' and Y.Lname = 'Mohamed'

--Retrieve the names of all employees and the names of the projects they are working on, sorted by the project name.Select E.*
Select E.*
from  Department D inner join  Employee E 
on D.Dnumber = E.Dno
inner join 
Project P
on D.Dnumber = P.Dnum
Order by P.Pname

--For each project located in Cairo City , find the project number, the controlling department name ,the department manager last name ,address and birthdate.
Select P.Pnumber , D.Dname , E.Address,E.Bdate ,E.Lname
from  Department D inner join  Project P
on D.Dnumber = P.Dnum and P.Plocation = 'Cairo'
inner join 
Employee E
on E.SSN=D.Mgrssn

--Display All Data of the mangers
Select E.*
from Employee E, Department D
Where E.SSN = D.Mgrssn

--Display All Employees data and the data of their dependents even if they have no dependents
Select E.*
from Employee E Left outer join Dependent D 
on E.SSN = D.Essn

--Insert your personal data to the employee table as a new employee in department number 30, SSN = 102672, Superssn = 112233, salary=3000.
insert into Employee
values('Sara',Null,'Saad',102672,1980-01-01,'Fayoum',3000,'F',10,30)

--Insert another employee with personal data your friend as new employee in department number 30, SSN = 102660, but don’t enter any value for salary or manager number to him.
insert into Employee
values('Fares',Null,'Saad',102660,1980-01-01,'Fayoum',NULL,'F',NULL,30)

--Upgrade your salary by 20 % of its last value.
update Employee
set Salary += Salary*0.20
Where SSN = 102672

------------------------------------------------------------------------------------------
--**Day (4)**

--Display (Using Union Function)
--a)The name and the gender of the dependence that's gender is Female and depending on Female Employee.
--b)And the male dependence that depends on Male Employee.
Select D.Dependent_name ,D.Sex 
From Dependent D , Employee E
Where E.SSN = D.Essn and D.Sex ='F' and E.Sex = 'F'
Union  
Select D.Dependent_name ,D.Sex 
From Dependent D , Employee E
Where E.SSN = D.Essn and D.Sex ='M' and E.Sex = 'M'

--For each project, list the project name and the total hours per week (for all employees) spent on that project.
Select P.Pname ,sum (W.Hours)
from Project p , Works_on W
Where P.Pnumber = W.Pno
group by P.Pname

--Display the data of the department which has the smallest employee ID over all employees' ID.
Select *
from Department
Where Dnumber = (select Dno
                from Employee
				where SSN = (
				Select min(SSN) From Employee))

--For each department, retrieve the department name and the maximum, minimum and average salary of its employees.
Select D.Dname , min(E.Salary),max(E.Salary),AVG(E.Salary)
from Department D , Employee E
Where D.Dnumber = E.Dno
group by D.Dname

--List the last name of all managers who have no dependents.
Select E.Fname + '' + Lname as [Full Name]
From  Employee E , ( select MGRSSN from Department where MGRSSN not in( select ESSN from Dependent ) ) newtable2 
where newtable2.MGRSSN = E.SSN

--For each department-- if its average salary is less than the average salary of all employees-- display its number, name and number of its employees.
Select D.Dname , D.Dnumber , count(E.SSN)
From Department D , Employee E
Where D.Dnumber = E.Dno 
Group by D.Dname , D.Dnumber 
Having Avg (E.Salary) < (Select Avg (Salary) From Employee)

--Retrieve a list of employees and the projects they are working on ordered by department and within each department, ordered alphabetically by last name, first name.
Select E.Fname , E.Lname  ,D.Dname
From Department D Inner Join  Project P
on D.Dnumber = P.Dnum
Inner Join 
Employee E
on D.Dnumber = E.Dno
Order by D.Dname ,E.Fname , E.Lname

--Try to get the max 2 salaries using subquery
Select Top (2) Salary 
from ( Select Salary from Employee ) as new
Order by Salary Desc

--Get the full name of employees that is similar to any dependent name
Select E.Fname +''+ E.Lname as [Full Name]
From Employee E , Dependent D
Where E.Fname +''+ E.Lname  = D.Dependent_name

--Try to update all salaries of employees who work in Project ‘Al Rabwah’ by 30% 
Update Employee
Set Salary += Salary*0.30
Where SSN in (
Select Essn
From  Works_on W , Project P
Where P.Pnumber = W.pno and Pname ='Al Rabwah')

--Display the employee number and name if at least one of them have dependents (use exists keyword) 
Select E.SSN, E.Fname + '' + E.Lname as [Full Name]
From Employee E
Where Exists (
    Select *
    From Dependent D
    Where E.SSN =D.Essn 
)

--In the department table insert new department called "DEPT IT" , with id 100, employee with SSN = 112233 as a manager for this department. The start date for this manager is '1-11-2006'
insert into Employee
values('Ahmed',Null,'Mohamed',112233,1980-01-01,'Fayoum',NULL,'F',NULL,30)
insert into Department
Values('DEPT IT' , 100 , 112233 ,1-11-2006)

--Do what is required if you know that : Mrs.Noha Mohamed(SSN=968574)  moved to be the manager of the new department (id = 100), and they give you(your SSN =102672) her position (Dept. 20 manager) 
--First try to update her record in the department table
insert into Employee
values('Ahmed',Null,'Mohamed',968574,1980-01-01,'Fayoum',NULL,'F',NULL,30)
update Department
set Mgrssn = 968574
where Dnumber = 100

--Update your record to be department 20 manager.
update Department
set Dnumber = 60
where Mgrssn = 968574

--Update the data of employee number=102660 to be in your teamwork (he will be supervised by you) (your SSN =102672)
update Employee
set Dno = (select Dnumber from Department where Mgrssn = 102672)
where SSN = 102660
update Employee
set Superssn = 102672
where SSN = 102660


--Unfortunately the company ended the contract with Mr. Kamel Mohamed (SSN=223344) so try to delete his data from your database in case you know that you will be temporarily in his position.
--Hint: (Check if Mr. Kamel has dependents, works as a department manager, supervises any employees or works in any projects and handle these cases).
update Department
set Mgrssn = 102672
where Mgrssn =  223344


delete from Dependent
where ESSN = 223344

update Employee
set Superssn = 102672
where Superssn = 223344

update Works_on
set Essn = 102672
where Essn = 223344

delete from Employee
where SSN = 223344

------------------------------------------------------------------------------------------
--**Day (5)**

Use ITI

--Retrieve number of students who have a value in their age. 
Select count (St_Id) 
from Student
Where St_Age is not null

--Get all instructors Names without repetition
Select distinct Ins_Name 
from Instructor

--Display student with the following Format (use isNull function)
Select isnull(St_Id,'Unknown') as ID ,isnull (St_Fname+''+St_Lname  ,'Unknown') as [Full name]  , isnull(D.Dept_Name,'Unknown') as [Department Name] 
From Student S, Department D
Where D.Dept_Id = S.Dept_Id

--Display instructor Name and Department Name ,Note: display all the instructors if they are attached to a department or not
Select I.Ins_Name , D.Dept_Name as [Department Name] 
From Instructor I left outer join  Department D
On D.Dept_Id = I.Dept_Id

--Display student full name and the name of the course he is taking For only courses which have a grade  
Select S.St_Fname+''+S.St_Lname as [Full Name] , C.Crs_Name
From Student S Inner Join Stud_Course SC
on S.St_id = SC.St_id
Inner Join
Course C
On C.Crs_Id = SC.Crs_Id
Where Grade is not null

--Display number of courses for each topic name
Select Count(C.Crs_Id), T.Top_Name
From Topic T Inner Join Course C
On  T.Top_Id= C.Top_Id
group by T.Top_Name

--Display max and min salary for instructors
Select min(salary),max(salary)
from Instructor

--Display instructors who have salaries less than the average salary of all instructors.
Select *
from Instructor
Where Salary < (select avg(Salary) from Instructor)

--Display the Department name that contains the instructor who receives the minimum salary.
Select Dept_name
from Instructor I , Department D 
Where D.Dept_Id = I.Dept_Id and I.Salary = (select Min(I.Salary ) from Instructor)

--Select max two salaries in instructor table. 
Select Top (2)Salary
from Instructor
Order by Salary DESC
--OR
Select Salary
from ( Select Salary ,Row_Number() Over(order by Salary DESC) as RN From Instructor ) AS New
Where RN IN (1,2) 

--Select instructor name and his salary but if there is no salary display instructor bonus. “use one of coalesce Function”
Select Ins_Name , Coalesce( Convert(Varchar(20),Salary) , 'Bouns' )
from Instructor

--Select Average Salary for instructors 
Select AVG(Salary)
From Instructor

--Select Student first name and the data of his supervisor 
select ST.St_Fname as STName , SUP.*
from student ST , Student SUP
where SUP.St_Id = ST.St_super 

--Write a query to select the highest two salaries in Each Department for instructors who have salaries. “using one of Ranking Functions”
Select Salary as [Highest Two Salaries] , Dept_Id 
from ( Select Salary ,Dept_Id ,Row_Number() Over(Partition by Dept_Id order by Salary DESC) as RN From Instructor Where Salary is not null ) AS New
Where RN IN (1,2) 

--Write a query to select a random  student from each department.  “using one of Ranking Functions”
Select *
from ( Select * ,Row_Number() Over(Partition by Dept_Id order by newid() ) as RN From Student ) AS New

--Display the SalesOrderID, ShipDate of the SalesOrderHearder table (Sales schema) to designate SalesOrders that occurred within the period ‘7/28/2002’ and ‘7/29/2014’
Use AdventureWorks2012
Select SalesOrderID, ShipDate 
From Sales.SalesOrderHeader
Where OrderDate between '7/28/2002' and '7/29/2014'

--Display only Products(Production schema) with a StandardCost below $110.00 (show ProductID, Name only)
Select Production.Product.ProductID , Production.Product.Name 
From Production.Product
Where Production.Product.StandardCost < 11000

--3.	Display ProductID, Name if its weight is unknown
Select P.ProductID , P.Name 
From Production.Product p
Where P.Weight iS NULL

--Display all Products with a Silver, Black, or Red Color
Select P.ProductID , P.Name 
From Production.Product p
Where P.Color IN ('Silver','Black','Red ')

--Display any Product with a Name starting with the letter B
Select P.ProductID , P.Name 
From Production.Product p
Where P.Name Like 'B%'

--Run the following Query
--UPDATE Production.ProductDescription
--SET Description = 'Chromoly steel_High of defects'
--WHERE ProductDescriptionID = 3
--Then write a query that displays any Product description with underscore value in its description.
UPDATE Production.ProductDescription
SET Description = 'Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3

Select *
From Production.ProductDescription p
Where P.Description Like '%[_]%'

--Calculate sum of TotalDue for each OrderDate in Sales.SalesOrderHeader table for the period between  '7/1/2001' and '7/31/2014'
Select sum(S.TotalDue) , S.OrderDate
From Sales.SalesOrderHeader S
Where  S.OrderDate between  '7/1/2001' and '7/31/2014'
group by S.OrderDate

--Display the Employees HireDate (note no repeated values are allowed)
Select distinct HE.HireDate
From HumanResources.Employee HE

--Calculate the average of the unique ListPrices in the Product table
Select AVG(Distinct p.ListPrice)
From Production.Product p

--Display the Product Name and its ListPrice within the values of 100 and 120 the list should has the following format "The [product name] is only! [List price]" (the list will be sorted according to its ListPrice value)
Select 'The ' + p.Name + ' is only' + Convert(Varchar(20),p.ListPrice)
From Production.Product p
Where p.ListPrice between 100 and 120 
Order by p.ListPrice

--a)Transfer the rowguid ,Name, SalesPersonID, Demographics from Sales.Store table  in a newly created table named [store_Archive]
--Note: Check your database to see the new table and how many rows in it?
--b)Try the previous query but without transferring the data? 
select S.rowguid , S.Name , S.SalesPersonID , S.Demographics into store_Archive
from sales.Store S
select S.rowguid , S.Name , S.SalesPersonID , S.Demographics into store_Archive
from sales.Store S
Where 1 = 2

--Using union statement, retrieve the today’s date in different styles
Select Convert(Varchar(20), getdate(),101)
UNION
Select Convert(Varchar(20), getdate(),102)
UNION
Select Convert(Varchar(20), getdate(),103)
UNION
Select Convert(Varchar(20), getdate(),104)
UNION
Select Convert(Varchar(20), getdate(),105)
UNION
Select format(getdate(),'dd-MM-yy')
UNION
Select format(getdate(),'MM-ddd-yy')
UNION
Select format(getdate(),'dddd')
UNION
Select format(getdate(),'MMM')
UNION
Select format(getdate(),'MMMM')
UNION
Select format(getdate(),'MM-ddd-yy hh mm ss')

--Display results of the following two statements and explain what is the meaning of @@AnyExpression
select @@VERSION
select @@SERVERNAME
--@@AnyExpression is a global Variable


------------------------------------------------------------------------------------------
--**Day (7)**

USE ITI

--Create a scalar function that takes date and returns Month name of that date.
Create Function Month_name (@date date)
Returns Varchar(20)
begin 
Declare @Month_name Varchar(20)
Select @Month_name = Format(@date , 'MMMM')
Return @Month_name
end 

Select dbo.Month_name('12/1/2026')

--Create a multi-statements table-valued function that takes 2 integers and returns the values between them.
Create Function Numbers (@Start int ,@End int)
Returns @t table
(
 numbers int 
)
as
begin 
Declare @current int = @Start+1
while  @current < @End+1
	begin
		insert into @t 
		Values (@current)
		set @current += 1
		if @current = @End -1
			begin
				insert into @t 
				Values (@current)
				break
			end
	end
	return
end 

Select * from Numbers(20,50)

--Create a tabled valued function that takes Student No and returns Department Name with Student full name.
Create Function Student_info (@id int)
Returns table
as 
return 
(
Select S.St_Fname+' '+S.St_Lname as [Full Name] , D.Dept_Name as [Department name] 
from Student S , Department D
Where D.Dept_Id = S.Dept_Id  and S.Dept_Id = @id
)

Select * from  Student_info(20)

--Create a scalar function that takes Student ID and returns a message to user 
--a.If first name and Last name are null then display 'First name & last name are null'
--b.If First name is null then display 'first name is null'
--c.If Last name is null then display 'last name is null'
--d.Else display 'First name & last name are not null'
Create Function maesage(@id int)
Returns Varchar(50)
begin 
Declare @x Varchar(50) , @y Varchar(50) , @maesage Varchar(50)
 select @x = St_Fname , @y = St_Lname
 from Student
 Where St_Id = @id
 if @x is Null and @y is Null
	select @maesage = 'First name & last name are null'
 else if @x is Null 
	select @maesage = 'first name is null'
 else if @y is Null 
	select @maesage = 'Last name is null'
else
	select @maesage = 'First name & last name are not null'
return @maesage
end

select dbo.maesage(12)

--Create a function that takes integer which represents manager ID and displays department name, Manager Name and hiring date 
Create Function manager_info (@id int)
Returns table
as 
return 
(
Select D.Dept_Name , D.Dept_Manager,D.Manager_hiredate ,I.Ins_Name
from Department D , Instructor I
Where  D.Dept_Id = I.Dept_Id and D.Dept_Id = @id
)

Select * from manager_info(30)

--Create multi-statements table-valued function that takes a string
--If string='first name' returns student first name
--If string='last name' returns student last name 
--If string='full name' returns Full Name from student table 
--Note: Use “ISNULL” function
Create Function Name (@word varchar(50), @id int)
Returns @t table
(
	name varchar(50)
)
as
begin 
	declare @x varchar(50) , @y varchar(50) 
	select @x = St_Fname , @y = St_Lname 
	from Student
	where St_Id = @id
	 if @word  = 'First' 
		insert into @t
		select ISnull(@x,'Unknown')
	 else if  @word  = 'Last' 
		insert into @t
		select ISnull(@y,'Unknown')
	 else if  @word  = 'Full name' 
		insert into @t
		select ISnull(@x+' '+@y ,'Unknown') as [Full name]
	 else 
		insert into @t
		Values ('Enter First, Last or Full name')
return 
end

Select * from Name('First' , 10)
 
--Write a query that returns the Student No and Student first name without the last char
Select St_Id , substring(St_Fname,1,Len(St_Fname)-1) 
From Student

--Give Me one Example about Hierarchyid
SELECT s.St_Fname AS Student, sp.St_Fname AS Supervisor
FROM Student s LEFT JOIN Student sp
ON sp.St_Id = s.St_super 


------------------------------------------------------------------------------------------
--**Day (8)**

Use ITI

 --Create a view that displays student full name, course name if the student has a grade more than 50. 
create view vstudent 
as select S.St_Fname+' '+s.St_Lname as [Full name] , C.Crs_Name
from Student S inner join Stud_Course SC 
on S.St_Id =  SC.St_Id
inner join
Course C
on C.Crs_Id = SC.Crs_Id
Where SC.Grade > 50

Select * from vstudent

--Create an Encrypted view that displays manager names and the topics they teach. 
Create View vmanagers
With Encryption 
as 
Select I.Ins_Name , T.Top_Name
from Department D , Instructor I , Ins_Course IC , Course C , Topic T 
Where D.Dept_Id = I.Dept_Id and I.Ins_Id = IC.Ins_Id and IC.Crs_Id = C.Crs_Id and C.Top_Id = T.Top_Id

Select * from vmanagers
sp_helptext 'vmanagers'

--Create a view that will display Instructor Name, Department Name for the ‘SD’ or ‘Java’ Department “use Schema binding” and describe what is the meaning of Schema Binding
Create View vinstructor
With Schemabinding
as 
Select I.Ins_Name , D.Dept_Name
from dbo.Department D , dbo.Instructor I 
Where D.Dept_Id = I.Dept_Id and D.Dept_Name in ('SD' , 'Java’ ')

Select * from vinstructor

--Create a view “V1” that displays student data for student who lives in Alex or Cairo. 
--Note: Prevent the users to run the following query 
--Update V1 set st_address=’tanta’
--Where st_address=’alex’;
Create View V1
With Encryption 
as 
Select *
from Student
Where St_Address in ('alex' , 'Cairo')
With check option

Select * from V1

--Create index on column (Hiredate) that allow u to cluster the data in table Department. What will happen?
Create clustered index i1
on Department(Manager_hiredate)
-- Cannot create more than one clustered index on table Department

--Create index that allow u to enter unique ages in student table. What will happen?
Create Unique index i2
on Student(St_age)
--Cannot create Unique index because a duplicate

--Create temporary table [Session based] on Company DB to save employee name and his today task.
Use Company
Create Table #Tab
(
	emp_name varchar(20) ,
	today_task varchar(50)
)

--Create a view that will display the project name and the number of employees work on it. “Use Company DB”
Create view vproject (pname , count)
as
Select P.Pname , COUNT(W.Essn)
From Project P ,  Works_on W
Where p.Pnumber = W.Pno 
Group by p.Pname

Select * from vproject

--Using Merge statement between the following two tables [User ID, Transaction Amount]
Create table Daily_Transaction
(
id int ,
Daily_value Int
)
insert into Daily_Transaction
Values (1,1000),(2,2000),(3,1000)

Create table Last_Transaction
(
id int ,
Last_value Int
)
insert into Last_Transaction
Values (1,4000),(4,2000),(2,10000)

Merge into Last_Transaction T 
using Daily_Transaction S
on T.id = S.id
When matched then 
update
set Last_value = Daily_value
When not matched by Target then
insert 
Values (id ,Daily_value)
When not matched by Source then
Delete ;

------------------------------------------------------------------------------------------
--**Day (9)**

--Display all the data from the Employee table (HumanResources Schema) 
--As an XML document “Use XML Raw”. “Use Adventure works DB” 
--A)	Elements
--B)	Attributes
USE AdventureWorks2012
Go
--A
select * from HumanResources.Employee
for xml raw('Emp') 

--B
select * from HumanResources.Employee
for xml raw('Emp') , elements


--Display Each Department Name with its instructors. “Use ITI DB”
--A)	Use XML Auto
--B)	Use XML Path
USE ITI
GO
--A
select * 
from Department D , Instructor I
Where D.Dept_Id = I.Dept_Id
for XML Auto

--B
select * 
from Department D , Instructor I
Where D.Dept_Id = I.Dept_Id
for XML Path

--Use the following variable to create a new table “customers” inside the company DB. Use OpenXML
declare @docs xml ='<customers>
              <customer FirstName="Bob" Zipcode="91126">
                     <order ID="12221">Laptop</order>
              </customer>
              <customer FirstName="Judy" Zipcode="23235">
                     <order ID="12221">Workstation</order>
              </customer>
              <customer FirstName="Howard" Zipcode="20009">
                     <order ID="3331122">Laptop</order>
              </customer>
              <customer FirstName="Mary" Zipcode="12345">
                     <order ID="555555">Server</order>
              </customer>
       </customers>'
declare @hdocs int

Exec sp_xml_preparedocument @hdocs output, @docs

select * into Customers 
from openxml (@hdocs, '//customer') 
with (C_Fname varchar(20) '@FirstName',
      C_Zipcode int '@Zipcode',
	   C_OrderID int 'order/@ID',
	  OrderDescription varchar(50) 'order')

Exec sp_xml_removedocument @hdocs

select * from Customers

--Create a stored procedure to show the number of students per department.[use ITI DB]  
USE ITI
GO
Create proc numofstud
as 
Select Dept_Id , Count(St_Id)
From Student
Group by Dept_Id

numofstud

--Create a stored procedure that will check for the # of employees in the project p1 if they are more than 3 print message to the user “'The number of employees in the project p1 is 3 or more'” if they are less display a message to the user “'The following employees work for the project p1'” in addition to the first name and last name of each one. [Company DB] 
Use Company
Go
Create proc numofemp
as
begin
	Declare @x int 
	Select  @x =  Count(W.Essn)
	From   Works_on W 
	Where Pno = 1 

	if @x > 3
		Select ('The number of employees in the project p1 is 3 or more')
	else 
		begin
			Select ('The following employees work for the project p1')
			union all
			Select  E.Fname+' '+E.Lname as [Full name] 
			From Employee E , Works_on W
			Where E.SSN = w.Essn and Pno = 1 
		End
End

numofemp

--Create a stored procedure that will be used in case there is an old employee has left the project and a new one become instead of him. The procedure should take 3 parameters (old Emp. number, new Emp. number and the project number) and it will be used to update works_on table. [Company DB]
Create proc updatedata @old_Emp_number int , @new_Emp_number int , @the_project_number int
as
update Works_on
set Essn = @new_Emp_number
Where Essn = @old_Emp_number and pno = @the_project_number

updatedata 1,2,10

--Create an Audit table with the following structure 
--ProjectNo 	UserName 	ModifiedDate 	Budget_Old 	Budget_New 
--  p2 	          Dbo 	      2008-01-31	   95000 	  200000 
--This table will be used to audit the update trials on the Budget column (Project table, Company DB)
--Example:
--If a user updated the budget column then the project number, user name that made that update, the date of the modification and the value of the old and the new budget will be inserted into the Audit table
--Note: This process will take place only if the user updated the budget column
Create table Audit 
(
projectno varchar(20),
username varchar(20),
modifydate date,
Budget_old int,
Budget_new int
)

create trigger	T1
on Project
after update
as
declare @new int , @old int , @pno varchar(20)
if update(Budjet)
Select @pno = pnumber from deleted 
Select @old = Budjet from deleted
Select @old = Budjet from inserted
insert into Audit
values (@pno , SUSER_NAME() , getdate() , @old , @new)

update project 
set Budjet = 1000
Where pnumber = 1 
Select * from Audit

--Create a trigger to prevent anyone from inserting a new record in the Department table [ITI DB]“Print a message for user to tell him that he can’t insert a new record in that table”
use ITI
go
create trigger	
on Department
instead of insert
as
Select ('You can’t insert a new record in that table') 

insert into Department(Dept_Id,Dept_Name)
Values (12 , 'OS')

--Create a trigger that prevents the insertion Process for Employee table in March [Company DB].
use Company
go
create trigger T4
on Employee
instead of insert
as
if Format(Getdate(),'MMMM' ) = 'March' 
Select ('You can’t insert a new record in that table') 

insert into Employee(ssn)
Values (12)

--Create a trigger that prevents users from altering any table in Company DB.
use Company
go
create trigger T7
on DATABASE
for CREATE_TABLE, ALTER_TABLE, DROP_TABLE
as
begin
Select ('You can’t alter a new record in that Datebase') 
Rollback
end

--Create a trigger on student table after insert to add Row in Student Audit table (Server User Name , Date, Note) where note will be “[username] Insert New Row with Key=[Key Value] in table [table name]”use ITI
use ITI
Go
Create table Ins_Audit
(
servername varchar(20),
modifydate datetime,
note varchar(100)
)
Go
create trigger	T11
on Student
after insert
as
Begin
declare @id int 
Select @id = St_Id from inserted 
insert into Ins_Audit
values (@@SERVERNAME , getdate() , suser_name()+'Try to insert new Row With Key'+Cast(@id  as varchar(20) ))
End

--Create a trigger on student table instead of delete to add Row in Student Audit table (Server User Name, Date, Note) where note will be“ try to delete Row with Key=[Key Value]”
use ITI
Go
create trigger	T12
on Student
Instead of Delete
as
Begin
declare @id int 
Select @id = St_Id from deleted 
insert into Ins_Audit
values (@@SERVERNAME , getdate() , suser_name()+'Try to insert new Row With Key'+Cast(@id  as varchar(20) ))
End



