use stores;
show tables;

-------------# JOINS -------------

-------------#INNER JOINS------------- it will take the common valuse from both table 

select c_name,dept_name from customers_table inner join dept
on dept.customer_id=customers_table.c_id;

select * from customers_table inner  join dept
on dept.customer_id=customers_table.c_id;

-------------#LEFT JOIN -------------it will show the entire or all rows in left table and on right table only show matching values in right table 

select * from customers_table left join dept on 
customers_table.c_id=dept.dept_id;

-------------#RIGHT JOIN -------------it will show the entire or all rows in rigth table and on  left table only show matching values in left table 

select * from customers_table right join dept on 
customers_table.c_id=dept.dept_id;




# left table is customers
select * from  customers_table;


ALTER table DEPT
DROP foreign key fk_c_id; # delete foregin key ;

create table customers_table(
c_id int primary key auto_increment,
c_name varchar(20),
c_addr varchar(20)
);

insert into customers_table(c_id,c_name,c_addr)values
(1,"jeshwanth","chennai");

insert into customers_table(c_id,c_name,c_addr)values
(2,"nivya","chennai");
insert into customers_table(c_id,c_name,c_addr)values
(3,"anu","kochi"); 
insert into customers_table(c_id,c_name,c_addr)values
(4,"godson","goa");
insert into customers_table(c_id,c_name,c_addr)values
(5,"lokesh",null);
insert into customers_table(c_id,c_name,c_addr)values
(6,"nigil","cuba");





select * from  dept;

#right table is dept
create table dept(
dept_id  int primary key auto_increment,
dept_name varchar(10),
customer_id int,
foreign key(customer_id )references customers_table(c_id)
);
insert into dept(dept_name,customer_id)values
("tester",1);
insert into dept(dept_name,customer_id)values
("iot dev",2);
insert into dept(dept_name,customer_id)values
("developer",3);
insert into dept(dept_name,customer_id)values
("admin",4);
insert into dept(dept_name,customer_id)values
("product MD ",5);
insert into dept(dept_name,customer_id)values
("project MD ",7);

alter table dept 
add constraint fk_c_id foreign key(customer_id)references customers_table(c_id); # ADD FOREGIN KEY

ALTER table DEPT
DROP foreign key fk_c_id; # delete foregin key 