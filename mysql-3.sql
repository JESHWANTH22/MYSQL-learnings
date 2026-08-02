create table product(
id int,
name varchar(20),
price int default 10
);

truncate product;
drop table product;


insert into product values(101,"rice",111);
insert into product values(102,"milk",112);
insert into product(id,name) values(103,"butter" );
insert into product(id,name)  values(104,"dal");

select * from product;