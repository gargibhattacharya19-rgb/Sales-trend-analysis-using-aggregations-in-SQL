create database task6
use task6
select * from dbo.online_sales
select distinct(InvoiceNo) from dbo.online_sales
--Analyze monthly revenue and order volume--
-- Use EXTRACT(MONTH FROM order_date) for month--
select DATENAME(MONTH,InvoiceDate) as MOnthname from dbo.online_sales
select FORMAT(InvoiceDate,'MMM') as monthabbr from dbo.online_sales
--month number---
select month(InvoiceDate) as monthnumber from dbo.online_sales
--group by revenue monthwise--

select Datename(Month,InvoiceDate) as monthname, sum((Quantity*UnitPrice)-ShippingCost-Discount) as totalrevenue from dbo.online_sales
group by Datename(Month,InvoiceDate) order by monthname

---using sum function to calculate total revenue and ranking it based on total revenue---
with MonthlyRevenue as( SELECT
        YEAR(InvoiceDate) AS SalesYear,
        MONTH(InvoiceDate) AS SalesMonth,
        DATENAME(MONTH, InvoiceDate) AS MonthName,
        SUM((Quantity * UnitPrice) - ShippingCost - Discount) AS TotalRevenue
    FROM dbo.online_sales
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate),
        DATENAME(MONTH, InvoiceDate)
        )
    select SalesYear,MonthName,TotalRevenue, Rank()Over(Partition by SalesYear order by TotalRevenue DESC) 
    AS RevenueRank from MonthlyRevenue Order by SalesYear,RevenueRank;
---using count(distinct(order_id)) for volume--
with Monthlymetrices as( SELECT
        YEAR(InvoiceDate) AS SalesYear,
        MONTH(InvoiceDate) AS SalesMonth,
        DATENAME(MONTH, InvoiceDate) AS MonthName,
        SUM((Quantity * UnitPrice) - ShippingCost - Discount) AS TotalRevenue,
        count(distinct InvoiceNo) as Ordervolume
    FROM dbo.online_sales
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate),
        DATENAME(MONTH, InvoiceDate)
        )
        select SalesYear,MonthName,TotalRevenue,Ordervolume from Monthlymetrices order by SalesYear,MonthName ;
        ---limit results for a specific time period---
        select Datename(month,InvoiceDate) as monthname ,SUM((Quantity * UnitPrice) - ShippingCost - Discount) AS TotalRevenue
        from dbo.online_sales where InvoiceDate>=(select DATEADD(DAY,-30,MAX(InvoiceDate)) from dbo.online_sales)
        group by Month(InvoiceDate),Datename(month,InvoiceDate) order by month(InvoiceDate);