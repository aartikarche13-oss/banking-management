show databases;
create database banking_db;
use banking_db;

create table customer(custmor_id int primary key,first_name varchar(50),last_name varchar(50),email varchar(100),phone varchar(10),AccountCreationDate date);
desc customer;
use banking_db;

create table customer(custmor_id int primary key,first_name varchar(50),last_name varchar(50),email varchar(100),phone varchar(10),AccountCreationDate date);

desc customer;
create table accounts(accountid int ,accounttype varchar(50),balance decimal(10,2));
create table transactions(transactionid int,transactindate date,account decimal(10,2),transactiontype varchar(20));
create table branches(branchid int,branchname varchar(100),branchaddress varchar(200),branchphone varchar(15));
create table accountbranches(assignmentdate date);
create table loan(loanid int,loanaccount decimal(10,2),interestrate decimal(5,2),startdate date,enddate date);
alter table customer add birthdate date;
alter table customer modify phone varchar(20);
alter table accounts add constraint chk_minbalence check (balance>=1000);
drop table accountbranches;
alter table accounts add customer_id int;
alter table accounts add constraint fk_accounts_customers foreign key (customer_id) references customer(custmor_id);
alter table customer modify first_name varchar(50)not null;
alter table customer add constraint uq_email unique (email);
desc customer;