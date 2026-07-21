USE stores; #primary key


create table transaction (
id int ,
amount varchar(10)
);

select * from transaction;
alter table transaction auto_increment=200;

ALTER TABLE `transaction`
ADD PRIMARY KEY (id),
MODIFY id INT AUTO_INCREMENT;

drop table transaction;
insert into transaction (id,amount) values(101,2000);

insert into transaction (amount) values(2000);
insert into transaction (amount) values(3000);
truncate transaction;