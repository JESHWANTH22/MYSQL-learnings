use employee;
set autocommit=1;
set sql_safe_updates =0;

select * from employee;

update employee
set emp_salary=80000,
emp_role ="tester"
where emp_id=105;

delete from employee where emp_name="lord";

create table emp (
name varchar(10),
joined_date datetime,
role varchar(20));

insert into emp values
("jeshwanth",current_date(),"tester"),
("nivya",current_date(),"tester"),
("anu",current_date(),"javadev");
DELETE FROM emp
WHERE DATE(joined_date) = CURRENT_DATE();

commit;
rollback;
select *from emp;