--1. Data Exploration 

SELECT *
FROM sales

SELECT *
FROM products

SELECT *
FROM customers

SELECT *
FROM city



--2. Data Analysis (KPIs and Insights)

-- Q.1 Coffee Consumers Count
-- How many people in each city are estimated to consume coffee, given that 25% of the population does?
SELECT city_name , 
       CONVERT(INT , ROUND(population * 0.25,2)) AS coffee_consumers 
FROM city
ORDER BY coffee_consumers DESC

--Output: 

---Delhi	   7750000
---Mumbai	   5100000
---Kolkata	   3725000
---Bangalore   3075000
---Chennai	   2775000
---Hyderabad   2500000
---Ahmedabad   2075000
---Pune	       1875000
---Surat	   1800000
---Jaipur	   1000000
---Lucknow	    950000
---Indore	    825000
---Kanpur	    775000
---Nagpur	    725000



-- Q.2
-- Total Revenue from Coffee Sales
-- What is the total revenue generated from coffee sales across all cities in the last quarter of 2023?
SELECT SUM(total) AS Total_Revenue
FROM sales 
WHERE YEAR(sale_date) = 2023 AND MONTH(sale_date) IN (9,10,11,12)


SELECT CI.city_name , SUM(total) AS Total_Revenue
FROM sales AS S
INNER JOIN customers AS C
ON C.customer_id = S.customer_id
INNER JOIN city AS CI
ON CI.city_id = C.city_id
WHERE YEAR(sale_date) = 2023 AND MONTH(sale_date) IN (9,10,11,12)
GROUP BY CI.city_name
ORDER BY Total_Revenue DESC

--Output: 

---Pune	       522730
---Chennai	   379000
---Bangalore   342480
---Jaipur	   302880
---Delhi	   294690
---Mumbai	    86940
---Kanpur	    81990
---Surat	    61660
---Kolkata	    58330
---Nagpur	    55060
---Hyderabad	52510
---Indore	    52070
---Ahmedabad	51810
---Lucknow	    49450



-- Q.3
-- Sales Count for Each Product
-- How many units of each coffee product have been sold?
SELECT P.product_name ,
       COUNT(DISTINCT S.sale_id) AS Total_Sold_Units
FROM sales AS S
INNER JOIN products AS P
ON P.product_id = S.product_id
GROUP BY P.product_name
ORDER BY Total_Sold_Units DESC

--Output:

---Cold Brew Coffee Pack (6 Bottles)	1326
---Ground Espresso Coffee (250g)	    1271
---Instant Coffee Powder (100g)	        1226
---Coffee Beans (500g)	                1218
---Tote Bag with Coffee Design	         776
---Vanilla Coffee Syrup (250ml)	         762
---Cold Brew Concentrate (500ml)	     312
---Organic Green Coffee Beans (500g)	 307
---Coffee Art Print	                     296
---Flavored Coffee Pods (Pack of 10)	 295
---Coffee Drip Bags (10 Bags)	         289
---Insulated Travel Mug	                 273
---Coffee Gift Hamper	                 270
---Customizable Coffee Coaster Set	     258
---Specialty Coffee Subscription	     258
---French Press Coffee Set	             257
---Caramel Syrup (250ml)	              96
---Coffee Plant Kit (DIY)	              91
---Coffee Bean Storage Canister           89
---Coffee Recipe Book	                  88
---Mocha Flavored Coffee Mix (200g)	      86
---Personalized Coffee Spoon	          83
---Coffee-Themed T-Shirt	              82
---Reusable Coffee Cup (Eco-friendly)	  78
---Glass Coffee Jar (500ml)           	  77
---Coffee-Themed Notebook	              76
---Stainless Steel Tumbler	              75
---Coffee Mug (Ceramic)	                  73



-- Q.4
-- Average Sales Amount per City
-- What is the average sales amount per customer in each city?
SELECT CI.city_name ,
       SUM(S.total) / COUNT(DISTINCT C.customer_id) AS Average_Sales_Per_Customer
FROM sales AS S
INNER JOIN customers AS C
ON C.customer_id = S.customer_id
INNER JOIN city AS CI
ON CI.city_id = C.city_id
GROUP BY CI.city_name
ORDER BY Average_Sales_Per_Customer DESC

--Output:

---Pune	       24197
---Chennai	   22479
---Bangalore   22054
---Jaipur	   11644
---Delhi	   11035
---Mumbai	    8703
---Indore	    6599
---Surat	    6538
---Hyderabad	6262
---Kolkata	    6123
---Kanpur	    6101
---Ahmedabad	5986
---Nagpur	    5835
---Lucknow	    5209



-- Q.5
-- City Population and Coffee Consumers (25%)
-- Provide a list of cities along with their populations and estimated coffee consumers.
-- return city_name, total current cx, estimated coffee consumers (25%)
SELECT CI.city_name , 
       COUNT(DISTINCT C.customer_id) AS total_current_customers,
       CONVERT(INT , ROUND((CI.population * 0.25),2)) AS estimated_coffee_consumers
FROM customers AS C
INNER JOIN city AS CI
ON CI.city_id = C.city_id
GROUP BY CI.city_name , CI.population
ORDER BY total_current_customers DESC 

--Output:

---Jaipur	 69	  1000000
---Delhi	 68	  7750000
---Pune	     52	  1875000
---Chennai	 42	  2775000
---Bangalore 39	  3075000
---Kanpur	 35	   775000
---Kolkata	 28	  3725000
---Mumbai	 27	  5100000
---Surat	 27	  1800000
---Nagpur	 24	   725000
---Ahmedabad 23	  2075000
---Hyderabad 21	  2500000
---Indore	 21	   825000
---Lucknow	 21	   950000



-- Q6
-- Top Selling Products by City
-- What are the top 3 selling products in each city based on sales volume?
SELECT *
FROM (
      SELECT 
             P.product_name ,
             CI.city_name ,
             COUNT(DISTINCT S.sale_id) AS Total_Orders ,
             DENSE_RANK() OVER(PARTITION BY CI.city_name ORDER BY COUNT(DISTINCT S.sale_id) DESC) AS Ranking
      FROM products AS P 
      INNER JOIN sales AS S
      ON P.product_id = S.product_id
      INNER JOIN customers AS C
      ON C.customer_id = S.customer_id
      INNER JOIN city AS CI
      ON CI.city_id = C.city_id
      GROUP BY P.product_name , CI.city_name
    ) AS Inner_Query
WHERE Ranking <= 3

--Output:

---Cold Brew Coffee Pack (6 Bottles)	Ahmedabad	40	1
---Coffee Beans (500g)	                Ahmedabad	35	2
---Instant Coffee Powder (100g)	        Ahmedabad	26	3
---Cold Brew Coffee Pack (6 Bottles)	Bangalore	197	1
---Ground Espresso Coffee (250g)	    Bangalore	167	2
---Instant Coffee Powder (100g)	        Bangalore	150	3
---Cold Brew Coffee Pack (6 Bottles)	  Chennai	192	1
---Coffee Beans (500g)	                  Chennai	181	2
---Instant Coffee Powder (100g)	          Chennai	172	3
---Ground Espresso Coffee (250g)	        Delhi	183	1
---Instant Coffee Powder (100g)	            Delhi	170	2
---Coffee Beans (500g)	                    Delhi	161	3
---Instant Coffee Powder (100g)	        Hyderabad	36	1
---Cold Brew Coffee Pack (6 Bottles)	Hyderabad	28	2
---Ground Espresso Coffee (250g)	    Hyderabad	27	3
---Instant Coffee Powder (100g)	           Indore	33	1
---Ground Espresso Coffee (250g)	       Indore	26	2
---Cold Brew Coffee Pack (6 Bottles)	   Indore	26	2
---Coffee Beans (500g)	                   Indore	23	3
---Cold Brew Coffee Pack (6 Bottles)	   Jaipur	178	1
---Coffee Beans (500g)	                   Jaipur	175	2
---Instant Coffee Powder (100g)	           Jaipur	170	3
---Cold Brew Coffee Pack (6 Bottles)	   Kanpur	57	1
---Ground Espresso Coffee (250g)	       Kanpur	55	2
---Coffee Beans (500g)	                   Kanpur	50	3
---Ground Espresso Coffee (250g)	      Kolkata	45	1
---Cold Brew Coffee Pack (6 Bottles)	  Kolkata	44	2
---Coffee Beans (500g)	                  Kolkata	38	3
---Instant Coffee Powder (100g)	          Lucknow	28	1
---Coffee Beans (500g)	                  Lucknow	25	2
---Ground Espresso Coffee (250g)	      Lucknow	23	3
---Cold Brew Coffee Pack (6 Bottles)	  Lucknow	23	3
---Ground Espresso Coffee (250g)	       Mumbai	62	1
---Instant Coffee Powder (100g)	           Mumbai	60	2
---Cold Brew Coffee Pack (6 Bottles)	   Mumbai	53	3
---Ground Espresso Coffee (250g)	       Nagpur	39	1
---Instant Coffee Powder (100g)	           Nagpur	29	2
---Cold Brew Coffee Pack (6 Bottles)	   Nagpur	28	3
---Coffee Beans (500g)	                   Nagpur	28	3
---Cold Brew Coffee Pack (6 Bottles)	     Pune	259	1
---Ground Espresso Coffee (250g)	         Pune	254	2
---Instant Coffee Powder (100g)	             Pune	245	3
---Coffee Beans (500g)	                    Surat	48	1
---Cold Brew Coffee Pack (6 Bottles)	    Surat	45	2
---Ground Espresso Coffee (250g)	       Surat	41	3



-- Q.7
-- Customer Segmentation by City
-- How many unique customers are there in each city who have purchased coffee products?
SELECT CI.city_name , 
       COUNT(DISTINCT C.customer_id) AS Total_Customers
FROM customers AS C
INNER JOIN city AS CI
ON CI.city_id = C.city_id
GROUP BY CI.city_name
ORDER BY Total_Customers DESC

--Output:

---Jaipur	   69
---Delhi	   68
---Pune	       52
---Chennai	   42
---Bangalore   39
---Kanpur	   35
---Kolkata	   28
---Surat	   27
---Mumbai	   27
---Nagpur	   24
---Ahmedabad   23
---Hyderabad   21
---Indore	   21
---Lucknow	   21



-- Q.8
-- Average Sale vs Rent
-- Find each city and their average sale per customer and avg rent per customer
SELECT CI.city_name ,
       ROUND(SUM(s.total) / COUNT(DISTINCT C.customer_id), 2) AS avg_sales_per_customer,
       ROUND(CI.estimated_rent / COUNT(DISTINCT C.customer_id), 2) AS avg_rent_per_customer
FROM sales AS S
INNER JOIN customers AS C
ON C.customer_id = S.customer_id
INNER JOIN city AS CI
ON CI.city_id = C.city_id
GROUP BY CI.city_name , CI.estimated_rent
ORDER BY avg_sales_per_customer DESC

--Output:

---Pune	       24197	294
---Chennai	   22479	407
---Bangalore   22054	761
---Jaipur	   11644	156
---Delhi	   11035	330
---Mumbai	    8703	1166
---Indore	    6599	300
---Surat	    6538	500
---Hyderabad	6262	1071
---Kolkata	    6123	578
---Kanpur	    6101	231
---Ahmedabad	5986	626
---Nagpur	    5835	300
---Lucknow	    5209	428



-- Q.9
-- Monthly Sales Growth
-- Sales growth rate: Calculate the percentage growth (or decline) in sales over different time periods (monthly)
-- by each city

SELECT 
       CI.city_name ,
       YEAR(S.sale_date) AS Year_Sale ,
       MONTH(S.sale_date) AS Month_Sale ,
       SUM(S.total) AS Total_Sales ,
       LAG(SUM(S.total)) OVER(PARTITION BY CI.city_name ORDER BY YEAR(S.sale_date) , MONTH(S.sale_date)) AS Previous_Total_Sales ,
       ((SUM(S.total) - LAG(SUM(S.total)) OVER(PARTITION BY CI.city_name ORDER BY YEAR(S.sale_date) , MONTH(S.sale_date)))) AS Difference_of_Total_Sales ,
       ROUND((SUM(S.total) - LAG(SUM(S.total)) OVER(PARTITION BY CI.city_name ORDER BY YEAR(S.sale_date) , MONTH(S.sale_date))) * 100.0 / LAG(SUM(S.total)) OVER(PARTITION BY CI.city_name ORDER BY YEAR(S.sale_date) , MONTH(S.sale_date)),2) AS monthly_growth_percentage
FROM sales AS S
INNER JOIN customers AS C
ON C.customer_id = S.customer_id
INNER JOIN city AS CI
ON CI.city_id = C.city_id
GROUP BY CI.city_name  , YEAR(S.sale_date) , MONTH(S.sale_date)