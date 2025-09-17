
--1 set pk and fk (done)
--2
Select p.Name,p.Price from Products p
where Price > 500

--3
select year(o.OrderDate),SUM(TotalAmount) from Orders o
group by year(o.OrderDate) 

--4
select c.Name,SUM(TotalAmount) from Orders o
left join Products p on o.ProductId = p.Id
left join Categories c on p.CategoryId = c.Id
group by c.Name

--5
Select p.Name, p.Price from Products p
order by p.Price desc

--6
select c.Name , COUNT(*) as order_Number from Customers c
left join Orders o on c.Id=o.CustomerId
group by c.Name

--7 
select c.Name, AVG(Price) from Products p
left join Categories c on p.CategoryId = c.Id
group by c.Name

--8
select p.Name, c.Name from Products p
left join Categories c on p.CategoryId = c.Id
order by p.Name , c.Name

--9
select c.Name,SUM(TotalAmount) from Orders o
left join Products p on o.ProductId = p.Id
left join Categories c on p.CategoryId = c.Id
where year(o.OrderDate) = 2023
group by c.Name

--10
select * from Orders o
left join Products p on o.ProductId = p.Id
left join Categories c on p.CategoryId = c.Id

--11
select c.Name, Sum(o.TotalAmount) from Orders o
left join Customers c on o.CustomerId= c.Id
group by c.Name

--12
select c.Name,COUNT(*) from Orders o 
left join Products p on o.ProductId = p.Id
left join Categories c on p.CategoryId = c.Id
group by c.Name

--13
select c.Name, COUNT(*) from Orders o
left join Customers c on o.CustomerId = c.Id
group by c.Name
order by COUNT(*) desc, c.Name

--14
select year(o1.OrderDate), COUNT(*) from Orders o1
join Orders o2 on o1.Id = o2.Id
group by year(o1.OrderDate)

--15
select Products.Name , COUNT(*) from Products
join Orders on Products.Id = Orders.ProductId
group by Products.Name
order by COUNT(*) desc






