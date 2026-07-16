Create Database Pizza_hut;

Create Table pizzas(
             pizza_id varchar(20),
			 pizza_type_id varchar(30),	
			 size varchar(10),	
			 price NUMERIC (4,2)
);

SELECT  * FROM  pizzas;

DROP TABLE ORDERS;
CREATE TABLE orders(
				order_id int ,
				date DATE,
				time TIME
);

SELECT * FROM ORDERS;

SELECT * FROM Order_details;

SELECT * FROM pizza_types;

--1) How many orders in order table ?--
SELECT COUNT(*)
FROM ORDERS;

--2)How many records in order_details?--
 SELECT COUNT(*)
 FROM ORDER_DETAILS;

 --3)How many Pizzas in Pizza Table ?--
 SELECT COUNT(*)
 FROM PIZZAS;

--4)How Many type of Pizza in the pizza_type?--
SELECT COUNT(CATEGORY)
FROM Pizza_types;

--5) Unique Pizza Category --
SELECT DISTINCT  CATEGORY 
FROM Pizza_types;

--6)Show all the pizza Sizes--
SELECT DISTINCT size
FROM pizzas;

--7)EXpensive Piza--
SELECT MaX(price)
FROM Pizzas;

--8)Chepest Pizza--
SELECT MIN(Price)
FROM Pizzas;

--9)Total Quantity Of Sold --
SELECT SUM (Quantity)AS Total_Quantity 
FROM order_details;


--10)Total Revenue --
SELECT  ROUND( SUM(od.quantity* p.price),2) AS Total_Revenue
FROM order_details od 
JOIN Pizzas p 
ON od.pizza_id=p.pizza_id;

--11) Har pizza category ki Total Quantity Sold--
SELECT pt.CATEGORY, SUM(od. quantity) AS total_quantity
FROM order_details od
JOIN pizzas p 
ON od. pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id=pt.pizza_type_id 
GROUP BY pt.category 
ORDER BY total_quantity DESC;

--12)Har Pizza Category Ki total Revenue--
SELECT pt.CATEGORY , sum(od.quantity *p.price) AS Total_quantity 
FROM order_details od
JOIN Pizzas p 
On od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id=pt.pizza_type_id
GROUP BY pt.category 
ORDER BY total_quantity DESC;

--13) Har Pizza Ki total Sales --
SELECT p.size ,SUM(od.quantity) AS Total_sales 
FROM order_details  od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
GROUP BY p.size
ORDER By total_sales DESC;

--14)Kis pizza Size Ki demand sbse Jyada hai ?--
SELECT p.size ,SUM(od.quantity) AS Total_sales 
FROM order_details  od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
GROUP BY p.size
ORDER By total_sales DESC
LIMIT 1;

--15)Average Price Pizza?--
SELECT AVG(PRICE)AS AVG_price 
FROM pizzas;

--16)Maximum Pizza Price --
SELECT MAX(price)AS maximum_price
FROM Pizzas;

--17)Minimum Pizza Price --
SELECT  MIN (price)AS minimum_price 
FROM Pizzas;

--18) Top 5 Most Ordered Pizzas --
SELECT  pt.name ,SUM(od.quantity)AS total_quantity 
FROM order_details  od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id=pt.pizza_type_id
GROUP BY pt.name 
ORDER By total_quantity DESC
LIMIT 5;

--19)Bottom  5 least Ordered pizzas --
SELECT  pt.name ,SUM(od.quantity)AS total_quantity 
FROM order_details  od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id=pt.pizza_type_id
GROUP BY pt.name 
ORDER By total_quantity ASC 
LIMIT 5;


--20)har pizza size ki avg price Nikalo --
SELECT p.size ,AVG(price) AS AVG_PRICE
FROM pizzas p
GROUP BY p.size;

--21) Har Pizza CAtegory m kitne Pizza types hai?--
SELECT  CATEGORY AS Total_pizza_types
FROM pizza_types
GROUP BY Category;

--22) Top 3 highest revenue generating pizzas --
SELECT pt.name ,SUM(od.quantity * p.price)AS Total_REVENUE
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.name 
ORDER BY Total_revenue DESC
LIMIT 3;

--23)Botom 3 Last Revenue Genreating Pizzas --

SELECT pt.name ,SUM(od.quantity * p.price)AS Total_REVENUE
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.name 
ORDER BY Total_revenue ASC
LIMIT 3;

--24)Top 5 Most expensixve Pizzas --
SELECT pt.name , p .price ,p.size
FROM pizza_types pt 
JOIN Pizzas p
ON pt.pizza_type_id =p.pizza_type_id
ORDER  BY p.price DESC 
LIMIT 5 ;


--25)Top 5 Cheapest Pizzas--
SELECT pt.name , p .price ,p.size
FROM pizza_types pt 
JOIN Pizzas p
ON pt.pizza_type_id =p.pizza_type_id
ORDER  BY p.price ASC 
LIMIT 5 ;


--26)Average Quantity Sold For each Pizzs ---
SELECT pt.name ,AVG(od.quantity) AS Avg_quantity 
FROM order_details od
JOIN pizzas  p 
ON od.pizza_id=p.pizza_id
JOIN Pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name 
ORDER BY Avg_quantity DESC ;

--27)Kis Category ki deemand sbse jyada hai --
SELECT pt.category ,sum(od.quantity)AS Total_quantity
FROM order_details od
JOIN pizzas  p 
ON od.pizza_id=p.pizza_id
JOIN Pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY Total_quantity DESC 
LIMIT 1;

--28)Kis category ka Sbse Jyada Revenue aya hai --
SELECT pt.category ,SUM(od.quantity * p.price)AS Total_REVENUE
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.Category
ORDER BY Total_revenue DESC
LIMIT 1;

--29)Kaun sa pizza Sbse jyada br order hua --
SELECT pt.name ,sum(od.order_id)AS total_orders
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.name
ORDER BY Total_orders DESC
LIMIT 1;

--30)Sirf Large(L) Size k  Total_revenue Nikloa --
SELECT SUM(od.quantity * p.price ) AS Total_revenue
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
where p.size='L';

--31)Sirf Classic Category Ki  Total_quantity Sold --
SELECT pt.category ,sum(od.quantity) AS Total_quantity 
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
WHERE  pt.category ='Classic'
GROUP BY pt.category;

--32) RS 20 se Jyada wala pizza ki avg price --
SELECT AVG(Price)AS Avg_prive 
FROM pizzas
Where price>20;

--33)Har Categgory ki ander Bse mehnga pizza --
SELECT pt.category ,pt.name,p.price AS Total_price 
FROM PIZZAS p
JOIN Pizza_types pt 
ON p.pizza_type_id=pt.pizza_type_id
where p.price=(
         SELECT MAX (p2.price)
		 FROM pizzas p2
		 JOIN pizza_types pt2
		 ON p2.pizza_id=pt2.pizza_type_id
		 WHERE pt2.category =pt.category 
);
--34)Har order  k sth pizza Name dikhao --
SELECT pt.name,od.order_id
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id;

--35)Har order m pizza Category bh dikhao--
SELECT od.order_id,
pt.category 
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id;

--36)Pizza Name, size aur price k sath dikhao --
SELECT pt.name ,p.size, p.price 
FROM pizzas p 
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id;


--37)Kis order m sbse JYADA Pizzas order hui ?--
SELECT od.order_id,sum(quantity) AS total_quantity
FROM order_details od
GROUP  BY order_id
ORDER BY  Total_quantity DESC 
LIMIT 1;

--38)Har Pizza Ki total Revenue Nikalo --
SELECT pt.name ,SUM(od.quantity*p.price)AS Total_revenue
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.name
Order By Total_revenue DESC;

--40)Har Pizza Kitni Bar Order Hua_-
SELECT pt.name,COUNT(od.order_id)AS total_orders 
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt .name
ORDER BY total_orders DESC ;

--41)Har category m kitne pizza types hai ?--
SELECT pt.category ,COUNT(pizza_type_id)AS Total_pizza_types
FROM pizza_types  pt 
GROUP BY category 
ORDER BY total_pizza_types DESC;

--42)Har Size ka avg price nikalo
SELECT p.size, AVG(Price)AS Total_average
FROM pizzas p 
GROUP BY p.size 
ORDER BY Total_average DESC;

--43)Top 10 revenue generating Pizzas--
SELECT pt.name ,SUM(od.quantity * p.price)AS Total_REVENUE
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.name 
ORDER BY Total_revenue DESC
LIMIT 10;

--44)Top 5 Revenue genrating categories--
SELECT pt.category ,SUM(od.quantity * p.price)AS Total_REVENUE
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id =p.pizza_type_id
GROUP BY pt.category
ORDER BY Total_revenue DESC
LIMIT 5;


--DATE AND TIME FUNCTIONS--
--45)Kis date Par Sbse Jyada Order Hua h ?
SELECT date, Count(order_id)AS Total_orders 
FROM Orders
GROUP BY Date 
ORDER BY Total_orders DESC 
LIMIT 1;

--46)Kis month m sbse Jyada Revenue hua hai ?--
SELECT EXTRACT(MONTH FROM DATE) AS MONTH,
       ROUND(Sum(od.quantity *p.price),2) AS Total_Revenue FROM orders o
JOIN Order_details od 
ON od.order_id=o.order_id
JOIN Pizzas p 
ON od.pizza_id=p.pizza_id
GROUP BY  month
ORDER BY Total_revenue DESC 
LIMIT 1;


--47)Kis weekday p sbse Jyada orders aye hai ?--
SELECT TO_CHAR(date,'DAY')AS  weekday ,
			COUNT (order_id ) AS total_orders
FROM Orders
GROUP BY weekday 
ORDER BY Total_orders DESC;

--48)Kis Hour me Sabse Jyaada Orders Aaaye ?--
SELECT  EXTRACT ( HOURS FROM Time) AS hour , 
			COUNT (Order_id ) AS Total_orders 
FROM orders 
GROUP BY hour 
ORDER BY  total_orders DESC
LIMIT 1;

--49)Morning VS Evening Orders Compare Karo --
SELECT 
CASE 
			WHEN EXTRACT (HOUR FROM TIME)<12
THEN 'Morning'
			WHEN EXTRACT (HOUR FROM TIME)>17
THEN'Afternon'
   ELSE'Evening'
END AS Time_Period,
COUNT(Order_id)AS Total_orders 
FROM Orders
GROUP BY TIME_Period
ORDER BY Total_orders DESC;


--50)Monthly sales Report bnao --
SELECT EXTRACT (MONTH FROM o.DATE)AS month,
			ROUND(SUM(Od.quantity *p.price),2)AS Total_revenue
FROM orders o 
JOIN Order_details od 
ON o.order_id=od.order_id 
JOIN Pizzas p
ON p.pizza_id=od.pizza_id
GROUP BY MONTH
ORDER BY month;


--51)Daily Sales Report Bnao --
SELECT o.date,
			ROUND(SUM(Od.quantity *p.price),2)AS Total_revenue
FROM orders o 
JOIN Order_details od 
ON o.order_id=od.order_id 
JOIN Pizzas p
ON p.pizza_id=od.pizza_id
GROUP BY o.date
ORDER BY o.date;

--52)Weekday ya weekennds revenue --
SELECT 
CASE 
			WHEN EXTRACT ( DOW FROM DATE ) IN (0,6)
THEN 'Weekend'
		ELSE 'Weekday'
END AS Day_type,
ROUND(SUM(od.quantity*p.price),2)AS 
Total_revenue
FROM Orders o 
JOIN Order_details od 
ON o.order_id=od.order_id 
JOIN Pizzas p
ON p.pizza_id=od.pizza_id
GROUP BY Day_type;

--53)Har month ki total Quantity Sold --
SELECT EXTRACT(Month From o.date)AS Month , 
   SUM(od.quantity)AS total_quantity 
FROM Orders o 
JOIN Order_details od 
ON o.order_id=od.order_id 
GROUP BY month
ORDER BY MONTH ;

--54) first or Last Ordr ki Date _-
SELECT MIN(date) as first_order_date,
MAX(Date)AS last_order_date
FROM Orders;

--55)Revenue k Hisab se Top 3 Pizzas --
SELECT pt.name ,SUM(od.quantity*p.price) AS Total_Revenue
FROM  pizza_types  pt 
JOIN pizzas p 
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON od.pizza_id=p.pizza_id
GROUP BY pt.name 
ORDER BY Total_Revenue DESC
LIMIT 3;

--56)Quantity k hisab se Top 3 Pizzas--
SELECT pt.name,SUM(od.quantity) AS Total_quantity 
FROM Order_details  od
JOIN Pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id=p.pizza_type_id
GROUP BY pt.name 
ORDER BY Total_quantity DESC
LIMIT 3;


--57)Sabase Kam Revwnue Wale Pizza--
SELECT pt.name ,SUM(od.quantity*p.price) AS Total_Revenue
FROM  pizza_types  pt 
JOIN pizzas p 
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON od.pizza_id=p.pizza_id
GROUP BY pt.name 
ORDER BY Total_Revenue ASC
LIMIT 3;

--58)Har category ka Average ka revenue--
SELECT pd.category,ROUND(AVG(od.quantity*p.price),2)AS total_Revenue
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pd
ON pd.pizza_type_id=p.pizza_type_id
GROUP BY pd.category 
ORDER BY Total_revenue ;


--59)Har Order k total Bill Amount 
SELECt od.order_id,ROUND(SUM(od.quantity*p.price)) AS Bill_amount
FROM order_details od
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
GROUP BY od.order_id
ORDER BY bill_amount DESC;


--60) 20  Rupees Se Jyada wala Pizzza K Name  Dekhao
SELECT pt.name,p.size,p.price FROM pizzas p 
JOIN pizza_types pt 
ON pt.pizza_type_id=p.pizza_type_id
WHERE p.price>20
ORDER BY p.price DESC;


--61) AVG Pizza SE Mehnga Ppizza Deikhao
SELECT pt.name,p.size,p.price FROM pizzas p 
JOIN pizza_types pt 
ON pt.pizza_type_id=p.pizza_type_id
WHERE p.price>(
				SELECT AVG(p.price) 
				FROM Pizzas p
);

--62) SIRF LARGE(L) Ka Size  Pizzas Ka revenue
SELECT p.size,(od.quantity*p.price)AS Total_Revenue 
FROM  order_details od 
JOIN Pizzas p 
ON od.pizza_id=p.pizza_id
WHERE p.size='L'
ORDER BY total_revenue  DESC;



--63) Chicken Catrgoryy k Total_sales Nikalo 
SELECT pt.category ,SUM(od.quantity*p.price)AS Total_sales 
FROM order_details od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id=p.pizza_type_id
WHERE category='Chicken'
GROUP BY pt.category ;

--64)Clssic Category K average Price Nikaloa 
SELECT pt.category ,ROUND(AVG(od.quantity*p.price),2)AS Total_sales 
FROM order_details od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt
ON pt.pizza_type_id=p.pizza_type_id
WHERE category='Classic'
GROUP BY pt.category ;


--WINDOW FUNCTION--
--65)Revenue K Bases P ROW_NUMBER()--
SELECT pt.name ,ROUND(SUM(od.quantity*p.price),2) AS Total_revenue,
ROW_NUMBER()OVER(ORDER BY SUM (od.quantity* p.price)DESC )
AS row_num 
FROM order_details od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt 
ON pt.pizza_type_id=p.pizza_type_id
GROUP BY pt.name ;

--66)Revenue k bases p RANK()--
SELECT pt.name ,ROUND(SUM(od.quantity*p.price),2) AS Total_revenue,
RANK()OVER(ORDER BY SUM (od.quantity* p.price)DESC )
AS row_num 
FROM order_details od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt 
ON pt.pizza_type_id=p.pizza_type_id
GROUP BY pt.name ;


--67)Revenue k Bases p DEBSE_RANK()
SELECT pt.name ,ROUND(SUM(od.quantity*p.price),2) AS Total_revenue,
DENSE_RANK()OVER(ORDER BY SUM (od.quantity* p.price)DESC )
AS row_num 
FROM order_details od 
JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt 
ON pt.pizza_type_id=p.pizza_type_id
GROUP BY pt.name ;

--68)Har Catregory k top-selling Pizza
SELECt *FROM (select pt .category ,pt .name , SUM(od.quantity) AS total_quantity ,
RoW_NUMBER ()OVER(Partition by  pt .Category ORDER BY SUM.(od.quantity)DESC)AS rn 
FROM Order_details od 
 JOIN pizzas p 
ON od.pizza_id=p.pizza_id
JOIN pizza_types pt 
ON p.pizza_type_id=pt .pizza_type_id 
GROUP BY pt.category,pt .name )t
WHERE rn =1;