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
(3,"nu","kochi");
insert into customers_table(c_id,c_name,c_addr)values
(4,"godson","goa");
insert into customers_table(c_id,c_name,c_addr)values
(5,"lokesh",null);

select * from  customers_table;

create table dept(
dept_id  int primary key auto_increment,
dept_name varchar(10),
customer_id int,
foreign key(customer_id )references customers_table(c_id)
);


select * from  dept;

# FOREIGEN KEY ALLOWES DULIPCATION VALUES IN CUSTOMER_ID BCSO IT ACT AS NORMAL VALUES INSIDE OF THE DEPT TABLE 
#BUT IN CUSTOMERS_TABLE IN C_ID SHOULD EXIST VALUES IN THE C_ID LIKE C_ID 1,2,3,....N

insert into dept(dept_name,customer_id)values
("tester",1);
insert into dept(dept_name,customer_id)values
("developer",2);
insert into dept(dept_name,customer_id)values
("developer",null);
insert into dept(dept_name,customer_id)values
("admin",3);
insert into dept(dept_name,customer_id)values
("product MD ",4);





delete FROM customers_table where c_id=1;


ALTER table DEPT
DROP foreign key dept_ibfk_1; # delete foregin key 

alter table dept 
add constraint fk_c_id foreign key(customer_id)references customers_table(c_id); # ADD FOREGIN KEY