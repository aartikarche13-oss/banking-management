show databases;
create database banking_db;
use banking_db;

create table customer(custmor_id int primary key,first_name varchar(50),last_name varchar(50),email varchar(100),phone varchar(10),AccountCreationDate date);
desc customer;
