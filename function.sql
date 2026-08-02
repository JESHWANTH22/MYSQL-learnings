create database function_table;
use function_table;


#-------------#FUNCTION & AGGREGATE FUNCTION ------------
select max(salary)from employee 
where age<25;

select MIN(age)from employee;

select AVG(age)from employee ;

select SUM(salary)as tolal_no_of_salary_ from employee ;

select COUNT(salary)as employee_high_salary from employee 
where age<25;

select CONCAT(NAME,"-",E_ID)from employee ;


#-------------#LOGICAL FUNCTION ------------

select * from employee 
where age>22 and salary>26000;   #---------------AND:- IT WILL CHECK FOR BOTH CONDITION ----------------

select * from employee 
where age>30 or salary>56000;     #---------------OR:- IT WILL CHECK FOR EIETHER THIS OR THAT CONDITION----------------

select * from employee 				#---------------NOT:- IT WILL CHECK FOR logical operator used to exclude values or conditions that match a specified condition.----------------
where NOT age=21 ; 


select * from employee 			/* #---------------BETWEEN IT CHECK RANGE IN BETWEEN ----------------*/
where age between 25 AND 36 ; 

select * from employee 				#---------------IN:- operator is used to retrieve rows where a column's value matches any value in a specified list.----------------
where age IN (35,29) ; 



create table employee(
e_id int primary key auto_increment,
name varchar(30)not null,
age int not null,
salary int not null
);

select * from employee;

describe employee;         #-------------#it will show tables detailes like primary key ,auto increment etc...-------------

insert into employee (name,age,salary)values(
"jeshwanth",21,25000);
insert into employee (name,age,salary)values(
"nivya",21,55000);
insert into employee (name,age,salary)values(
"godson",35,75000);
insert into employee (name,age,salary)values(
"lokesh",29,65000);
insert into employee (name,age,salary)values(
"max",21,5000);





