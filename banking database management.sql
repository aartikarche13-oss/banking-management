show databases;
create database banking_db;
use banking_db;

create table customer(custmor_id int primary key,first_name varchar(50),last_name varchar(50),email varchar(100),phone varchar(10),AccountCreationDate date);
desc customer;
use banking_db;

create table customer(custmor_id int primary key,first_name varchar(50),last_name varchar(50),email varchar(100),phone varchar(10),AccountCreationDate date);

desc customer;
select *from customer;

create table accounts(accountid int ,accounttype varchar(50),balance decimal(10,2));
select *from accounts;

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
insert into customer(custmor_id,first_name,last_name,email,phone,birthdate) values (01,"aarti","karche","aartka23@gmail.com","2345678907","2006-08-12"),(02,"swati","karche","swatik34@gmail.com","4325678954","2007-12-05");
insert into accounts(accountid,customer_id,accounttype,balance) values (02,01,"saveing",1233.88);
set sql_safe_updates=0;
update customer set phone="9999999999" where custmor_id=01;
select * from customer where custmor_id;
update customer set email="aartik12@gmail.com" where custmor_id=01;
select *from customer where custmor_id=01;
delete from accounts where accountid=02;
select *from accounts;
select *from customer;

select first_name, last_name, email, phone from customer;
select *from accounts where accounttype="saveing";
select * from accounts where balance>2500;
insert into transactions values (01,"2008-09-08",23456,"saveing"),(02,"2009-02-04",455433,"commen");
select *from transactions where account between 1000 and 200000;
select * from customer where custmor_id in (01,02);

desc accounts;
desc branches;
desc customer;
select *from branches;
ALTER TABLE accounts
ADD CONSTRAINT fk_accounts_customer
FOREIGN KEY (customer_id)
REFERENCES customer(custmor_id);

ALTER TABLE accounts
ADD branchid INT;
ALTER TABLE branches
ADD PRIMARY KEY (branchid);

alter table accounts add  constraint fk_accounts_branches foreign key(branchid) references branches(branchid);

alter table transactions add primary key (transactionid);
alter table accounts modify  accountid int primary key;
set sql_safe_updates=0;
insert into customer(custmor_id,first_name,last_name,email,phone,birthdate) values (03,"sujata","karche","sujatakar23@gmail.com","2345654345","2007-06-05"),(04,"nivant","karche","nivantk34@gmail.com","9876785476","2008-03-05"),(05,"nandini","dive","nandinikj23@gmail.com","3456789234","2006-07-08");
select * from customer;
insert into accounts(accountid,customer_id,accounttype,balance) values (01,02,"commen",23454),(03,04,"saveing",76587),(05,03,"commen",76098),(04,05,"saveing",345553);
select *from customer;
insert into transactions values(03,"2007-01-04",34566,"saving"),(04,"2008-03-04",23455,"commen");
ALTER TABLE customer
CHANGE COLUMN custmor_id customer_id INT NOT NULL;
ALTER TABLE transactions
ADD COLUMN accountid INT;
ALTER TABLE loan
ADD COLUMN customer_id INT;
ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_accounts
FOREIGN KEY (accountid)
REFERENCES accounts(accountid);
ALTER TABLE loan
ADD CONSTRAINT fk_loan_customer
FOREIGN KEY (customer_id)
REFERENCES customer(customer_id);
SHOW CREATE TABLE accounts;
SHOW CREATE TABLE transactions;
SHOW CREATE TABLE loan;
 delete from transactions where transactionid = 02;
 delete from accounts
where accountid = 02;

select *from transactions;
select *from transactions;
SELECT * FROM transactions
WHERE transactionid = 02;

SELECT * FROM accounts
WHERE accountid = 02;
select *from customer;

select *from customer where first_name like "s%";
SELECT AccountID, AccountType, Balance
FROM Accounts;
select *from accounts;
select *from accounts  balance where balance<15000;
select *from transactions where account between 1000 and 10000;
select *from customer where customer_id=01 and 02;
select *from customer where first_name like "A%";
SELECT *
FROM Customer
ORDER BY first_name ASC;
SELECT *
FROM Accounts
ORDER BY Balance DESC;
SELECT DISTINCT AccountType
FROM Accounts;
SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;
SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;
select *from customer where last_name like "%";
select * from transactions order by account limit 5;
select distinct transactiontype from transactions;
select * from transactions limit 1 offset 2;
SELECT *FROM Customer WHERE Phone IS NULL;
SELECT *
FROM Customer
WHERE Email IS NOT NULL;
select *from customer where email IS NULL;
select *from accounts where balance is not null;
SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;
SELECT TransactionID,
       account AS Amount,
       CASE
           WHEN account >= 20000 THEN 'High Transaction'
           WHEN account >= 10000 THEN 'Medium Transaction'
           ELSE 'Low Transaction'
       END AS TransactionCategory
FROM Transactions;
SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;
SELECT
    transactionid,
    account,
    SUM(account) OVER (
        ORDER BY transactindate, transactionid
    ) AS RunningTotal
FROM transactions;
SELECT TransactionID,
       Account,
       AVG(Account) OVER () AS AverageTransaction
FROM Transactions;
SELECT
    customer_id,
    accountid,
    balance,
    RANK() OVER (ORDER BY balance DESC) AS BalanceRank
FROM accounts;
SELECT
    accountid,
    balance,
    SUM(balance) OVER (
        ORDER BY accountid
    ) AS RunningTotal
FROM accounts;
SELECT
    transactionid,
    account AS Amount,
    MAX(account) OVER () AS MaximumTransaction
FROM transactions;
select *from customer where email like "%gmail%";
SELECT *
FROM Customer
WHERE Last_Name LIKE '%kar';
select *from customer where first_name like "R%";
select *from customer where email like "yahoo";
select *from customer where last_name like "%p";
select *from customer where phone like "%99";
SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');
SELECT *
FROM Transactions
WHERE TransactionType IN ('saving', 'commen');
SELECT *
FROM Customer
WHERE Customer_ID IN (01,02,03);
select *from transactions where Transactiontype in ("saving","commen");
select *from customer where  customer_id=01;
select *from customer where  customer_id=02;
select *from accounts;

SELECT *
FROM Accounts
WHERE AccountType IN ('Salary', 'Savings');
SELECT *
FROM Customer
ORDER BY Last_Name ASC;
SELECT *
FROM Accounts
ORDER BY Balance DESC;
SELECT *
FROM Transactions
ORDER BY Transactindate DESC;
select *from customer where first_name ;
select accountid,row_number() over (  order by accounttype asc) as account_2 from accounts;
select accountid,row_number() over (order by balance desc) as transac_balance from accounts;
select * ,row_number() over ( partition by first_name order by  phone asc) as customer_1 from customer;
SELECT *
FROM transactions
ORDER BY account DESC
LIMIT 3;
SELECT *
FROM customer
LIMIT 4;
SELECT *
FROM accounts
LIMIT 3 OFFSET 2;
SELECT *
FROM transactions
ORDER BY transactindate DESC
LIMIT 5;
SELECT *
FROM customer
ORDER BY first_name ASC;
SELECT *
FROM accounts
ORDER BY accounttype ASC;
SELECT *
FROM transactions
ORDER BY account DESC;
SELECT *
FROM customer
ORDER BY birthdate ASC;
SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;
SELECT *
FROM Customer
WHERE First_Name LIKE 'S%'
LIMIT 5;
SELECT *
FROM Transactions
WHERE TransactionType IN ('saving','commen')
ORDER BY TransactinDate DESC;
select * from customer;
SELECT
First_Name,
UPPER(First_Name) AS UpperCaseName
FROM customer;
SELECT
First_Name,
LOWER(First_Name) AS LowerCaseName
FROM customer;
SELECT
First_Name,
LENGTH(First_Name) AS NameLength
FROM customer;
SELECT
First_Name,
LEFT(First_Name,3) AS Initials
FROM customer;
SELECT
CONCAT(First_Name,' - ',Last_Name) AS FullName
FROM customer;
SELECT ROUND(1256.75) AS Rounded_Value;
SELECT CEIL(1256.25) AS Ceiling_Value;
SELECT FLOOR(1256.75) AS Floor_Value;
SELECT ABS(-2500) AS Absolute_Value;
SELECT MOD(25,4) AS Remainder;
select * from customer;
SELECT CURDATE(); 
SELECT NOW();
SELECT
Customer_ID,
YEAR(birthdate) AS BirthYear
FROM customer;
SELECT
Customer_ID,
MONTH(Birthdate) AS BirthMonth
FROM customer;
SELECT
Customer_ID,
DATEDIFF(CURDATE(),Birthdate) AS Days
FROM customer;
SELECT
    First_Name,
    Birthdate,
    IF(YEAR(Birthdate) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customer;
SELECT
    First_Name,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customer;
SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT
    First_Name,
    NULLIF(First_Name,'Priya') AS Result
FROM Customer;
SELECT SUM(Balance) as total_balance
FROM Accounts;
SELECT AVG(Balance) AS average_balance
FROM Accounts;
SELECT MAX(Balance) AS highest_balance
FROM Accounts;
SELECT MIN(Balance) AS lowest_balance
FROM Accounts;
SELECT COUNT(*) AS total_accounts
FROM Accounts;
SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;
SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;
Select
    LoanID,
    Customer_ID, Loanaccount, RANK() OVER(
        ORDER BY LoanAccount DESC
    ) AS LoanRank
FROM Loan;

select
    LoanID,
    Customer_ID,
    LoanAccount,
    DENSE_RANK() OVER(
        ORDER BY LoanAccount DESC
    ) AS DenseRank
FROM Loan;
SELECT
    LoanID,
    Customer_ID,
    LoanAccount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAccount DESC
    ) AS RowNumber
FROM Loan;
SELECT
    LoanID,
    Customer_ID,
    LoanAccount,
    ROW_NUMBER() OVER(
        PARTITION BY Customer_ID
        ORDER BY Loanaccount DESC
    ) AS RowNum
FROM Loan;
SELECT
    LoanID, Customer_ID,LoanAccount,
    SUM(LoanAccount) OVER(
        ORDER BY LoanAccount DESC
    ) AS RunningTotal
FROM Loan;
SELECT
    LoanID,
    Customer_ID,
    LoanAccount,
    LAG(LoanAccount) OVER(
        ORDER BY LoanAccount DESC
    ) AS PreviousLoanAmount
FROM Loan;
SELECT
    LoanID, Customer_ID, LoanAccount,
    LEAD(LoanAccount) OVER(
        ORDER BY LoanAccount DESC
    ) AS NextLoanAmount
FROM Loan;
select a.accountid, a.accounttype, a.Balance, t.transactionID, t.TransactinDate, t.TransactionType, t.account FROM Accounts a INNER JOIN Transactions t ON a.AccountID = t.AccountID;

select a.accountid,a.accounttype,a.balance ,t.transactionid,t.transactindate,t.transactiontype ,t.account from accounts a left join transactions t on a.accountid=t.accountid;

SELECT a.AccountID, a.AccountType, a.Balance, t.TransactionID, t.TransactinDate, t.TransactionType, t.AccountID FROM Accounts a INNER JOIN Transactions t ON a.AccountID = t.AccountID
WHERE a.AccountType = 'Savings';

INSERT INTO Accounts (AccountID, AccountType, Balance)
VALUES
(101, 'Savings', 25000),
(102, 'Salary', 45000),
(103, 'Current', 60000),
(104, 'Savings', 15000),
(105, 'Salary', 55000);
INSERT INTO Transactions 
(TransactionID, TransactinDate, AccountID, TransactionType, account)
VALUES
(201, '2026-12-01', 101, 'Deposit', 5000),
(202, '2026-12-02', 101, 'Payment', 2000),
(203, '2026-12-03', 102, 'Deposit', 10000),
(204, '2026-12-04', 102, 'Payment', 3000),
(205, '2026-12-05', 103, 'Deposit', 15000),
(206, '2026-12-06', 104, 'Payment', 1000),
(207, '2026-12-07', 105, 'Deposit', 8000);
SELECT Accounts.Balance FROM Transactions INNER JOIN Accounts ON Transactions.AccountID = Accounts.AccountID WHERE Accounts.Balance > 30000 ORDER BY Accounts.Balance;

select avg(account) from transactions;
select *from transactions where account> (select avg(account) from transactions);

select accountid ,accounttype,balance,customer_id from accounts where balance> (select avg(balance) from accounts) order by balance desc;
select accountid ,accounttype,balance,customer_id from accounts where accountid in (select accountid  from transactions where transactiontype="Deposit");
SELECT AccountID, AccountType, Balance, Customer_ID FROM Accounts WHERE Balance =(SELECT MAX(Balance) FROM Accounts);
CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    Customer_ID
FROM Accounts
WHERE Balance > 30000;
SELECT *
FROM High_Balance_Accounts;

DESC Accounts;

DESC Transactions;

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.accountid,
    a.accounttype,
    a.balance,
    a.customer_id,
    t.transactionid,
    t.transactindate,
    t.transactiontype,
    t.account
FROM Accounts a
INNER JOIN Transactions t
ON a.accountid = t.accountid
WHERE a.balance > 30000;




SELECT
    AccountID,
    AccountType,
    Balance,
    Customer_ID,
    Transactionid,
    TransactinDate,
    TransactionType,
    account
FROM High_Balance_Accounts
ORDER BY Balance DESC;
