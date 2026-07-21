create table employee( emp_id int,emp_name varchar(20),emp_role varchar(10),emp_salary decimal(7,2));


desc employee;


alter table employee add location varchar(30);

alter table employee modify column emp_salary integer;
alter table employee modify column emp_role varchar(50);
alter table employee add email varchar(30);
select * from employee;
insert into employee values
(
90000,00101,"jeshwanth","fullstackdeveloper","chennai","jeshwanth@gmail.com"),
(90000,00102,"anu","fullstackdeveloper","chennai","anu@gmail.com"),

(90000,00104,"gj","fullstackdeveloper","chennai","jgj@gmail.com");


insert into employee (emp_id,emp_name)values(105,"johnny");

insert into employee (emp_id,emp_name)values(555,"lord");
select * from employee where emp_id>102;
select * from employee where location is not null;