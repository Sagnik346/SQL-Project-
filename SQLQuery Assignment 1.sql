create database ABC_Fashion

use abc_fashion

create table Salesman
(SalesmanID int, SalesmanName varchar(255), Commission int, City varchar(255), Age int)

insert into salesman values
(101,'Joe',50,'California',17),
(102,'Simon',75,'Texas',25),
(103,'Jessie',105,'Florida',35),
(104,'Danny',100,'Texas',22),
(105,'Lia',65,'New Jersy',30)

select * from Salesman

create table Customer
(SalesmanID int, CustomerID int, CustomerName varchar(255), PurchaseAmount int)

insert into Customer values
(101,2345,'Andrew',550),
(103,1575,'Lucky',4500),
(104,2345,'Andrew',4000),
(107,3747,'Remona',2700),
(110,4004,'Julia',4545)

select * from Customer

create table OrderTable
(OrderID int, CustomerID int, SalesmanID int, OrderDate date, Amount int)

insert into OrderTable values
(5001,2345,101,'2021-07-04',550),
(5003,1234,105,'2022-02-15',1500)

select * from OrderTable

insert into OrderTable values
(5004,1575,103,'2022-05-10',4500)

--P_key

Alter table Salesman
add constraint PK_Salesman
primary key (SalesmanID)

sp_help Salesman

alter table salesman 
alter column salesmanID int not null  

Alter table Salesman
add constraint PK_Salesman
primary key (SalesmanID)

--D_constraint

alter table salesman
add constraint df_city
default 'Kolkata' for city 

--Foreign Key

alter table customer
add constraint FK_customer_salesman
foreign key (salesmanID)
REFERENCES Salesman(SalesmanId)

insert into salesman values
(107,'John',80,'Delhi',28),
(110,'David',90,'Mumbai',32)  

--NotNull constraint

alter table customer
alter column CustomerName varchar(255) not null

--Task 3
select * from Customer
where CustomerName like '%N'
and PurchaseAmount > 500

--Task 4

select salesmanid from Salesman
union
select salesmanid from Customer

select salesmanid from Salesman
union all
select salesmanid from Customer

--Task 5
SELECT * FROM Salesman;

SELECT * FROM Customer;

SELECT * FROM OrderTable

SELECT O.OrderDate,
    S.SalesmanName,
    C.CustomerName,
    S.Commission,
    S.City
FROM OrderTable O
INNER JOIN Customer C
ON O.CustomerId = C.CustomerId

INNER JOIN Salesman S
ON O.SalesmanId = S.SalesmanId

WHERE C.PurchaseAmount BETWEEN 500 AND 1500

--Task 6

select * from 
salesman s right join ordertable o
on S.salesmanID = O.salesmanID