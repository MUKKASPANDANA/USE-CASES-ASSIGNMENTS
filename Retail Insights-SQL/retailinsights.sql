create database RetailInsights;

use RetailInsights;

create table Categories
(
    CategoryID int primary key,
    CategoryName varchar(50)
);

create table Products
(
    ProductID int primary key,
    ProductName varchar(50),
    CategoryID int,
    StockCount int,
    Price decimal(10,2),
    ExpiryDate date,
    foreign key (CategoryID) references Categories(CategoryID)
);

create table SalesTransactions
(
    SaleID int primary key,
    ProductID int,
    Quantity int,
    SaleDate date,
    TotalAmount decimal(10,2),
    foreign key (ProductID) references Products(ProductID)
);

insert into Categories values
(1,'Groceries'),
(2,'Dairy'),
(3,'Snacks'),
(4,'Beverages'),
(5,'Fruits');

insert into Products values
(101,'Rice',1,120,60.00,'2026-05-20'),
(102,'Milk',2,80,30.00,'2026-04-25'),
(103,'Chips',3,40,20.00,'2026-09-10'),
(104,'Juice',4,90,50.00,'2026-04-27'),
(105,'Apple',5,70,15.00,'2026-04-24'),
(106,'Biscuits',3,55,25.00,'2026-08-15'),
(107,'Curd',2,65,35.00,'2026-04-28'),
(108,'Soap',1,100,45.00,'2026-12-10'),
(109,'Bread',2,95,25.00,'2026-04-26'),
(110,'Banana',5,85,10.00,'2026-04-23'),
(111,'Tea Powder',1,60,120.00,'2026-10-12'),
(112,'Cool Drink',4,110,40.00,'2026-05-01'),
(113,'Chocolate',3,75,35.00,'2026-07-14'),
(114,'Butter',2,45,55.00,'2026-04-29'),
(115,'Mango',5,130,20.00,'2026-04-30'),
(116,'Oil',1,150,140.00,'2026-11-20'),
(117,'Cookies',3,90,30.00,'2026-08-22'),
(118,'Water Bottle',4,200,20.00,'2027-01-01'),
(119,'Orange',5,65,18.00,'2026-04-28'),
(120,'Paneer',2,50,75.00,'2026-05-02');

insert into SalesTransactions values
(1,101,5,'2026-03-15',300.00),
(2,102,10,'2026-04-10',300.00),
(3,103,7,'2026-04-12',140.00),
(4,104,6,'2026-04-18',300.00),
(5,105,15,'2026-04-19',225.00),
(6,107,8,'2026-04-20',280.00),
(7,109,12,'2026-04-05',300.00),
(8,110,20,'2026-04-06',200.00),
(9,111,4,'2026-03-25',480.00),
(10,112,15,'2026-04-08',600.00),
(11,113,10,'2026-04-09',350.00),
(12,114,5,'2026-04-14',275.00),
(13,115,18,'2026-04-15',360.00),
(14,116,6,'2026-03-28',840.00),
(15,117,9,'2026-04-11',270.00),
(16,118,25,'2026-04-16',500.00),
(17,119,14,'2026-04-17',252.00),
(18,120,7,'2026-04-18',525.00);

select * from Products
where ExpiryDate between curdate() and curdate() + interval 7 day
and StockCount > 50;

select p.ProductID,
       p.ProductName
from Products p
left join SalesTransactions s
on p.ProductID = s.ProductID
and s.SaleDate >= curdate() - interval 2 month
where s.ProductID is null;

select c.CategoryName,
       sum(s.TotalAmount) as TotalRevenue
from Categories c
join Products p
on c.CategoryID = p.CategoryID
join SalesTransactions s
on p.ProductID = s.ProductID
where month(s.SaleDate) = month(curdate() - interval 1 month)
and year(s.SaleDate) = year(curdate() - interval 1 month)
group by c.CategoryName
order by TotalRevenue desc;