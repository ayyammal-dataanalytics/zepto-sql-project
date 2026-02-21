--SQL PROJECT ZEPTO ANALYSIS---

CREATE TABLE PRODUCT_DETAILS (
    ID NUMBER PRIMARY KEY,
    CATEGORY VARCHAR2(50) NOT NULL,
    NAME VARCHAR2(100) NOT NULL,
    MRP NUMBER(10,2) NOT NULL,
    DISCOUNTPERCENT NUMBER(5,2),
    AVAILABLEQUANTITY NUMBER NOT NULL,
    DISCOUNTEDSELLINGPRICE NUMBER(10,2),
    WEIGHTINGMS NUMBER,
    OUTOFSTOCK VARCHAR2(5),
    QUANTITY NUMBER
);

SELECT * FROM zepto;

SELECT * FROM zepto_1;

DROP TABLE zepto;

ALTER TABLE zepto_1 RENAME TO zepto;

SELECT COUNT(*) FROM zepto;

SELECT * FROM zepto
FETCH FIRST 10 ROWS ONLY;

--count of rows

SELECT COUNT(*) AS total_rows
FROM zepto;

--check nullvalues

SELECT *
FROM zepto
WHERE name IS NULL
   OR category IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR discountedSellingPrice IS NULL
   OR weightInGms IS NULL
   OR availableQuantity IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;
 
 SELECT
   COUNT(*) AS total_rows,
   COUNT(name) AS name_not_null,
   COUNT(category) AS category_not_null,
   COUNT(mrp) AS mrp_not_null,
   COUNT(discountPercent) AS discount_not_null,
   COUNT(discountedSellingPrice) AS dsp_not_null,
   COUNT(weightInGms) AS weight_not_null,
   COUNT(availableQuantity) AS available_not_null,
   COUNT(outOfStock) AS stock_not_null,
   COUNT(quantity) AS quantity_not_null
FROM zepto;

--different product categories

SELECT DISTINCT category
FROM zepto
ORDER BY category;


SELECT category, COUNT(*) AS num_products
FROM zepto
GROUP BY category
ORDER BY num_products DESC;

--products in stock vs out of stock

SELECT outOfStock, COUNT(ID) AS num_products
FROM zepto
GROUP BY outOfStock;

--product names present multiple times

SELECT name, COUNT(ID) AS number_of_ID
FROM zepto
GROUP BY name
HAVING COUNT(ID) > 1
ORDER BY number_of_ID DESC;

---check mrp = 0 or discountedSellingPrice = 0---

SELECT *
FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;

---deleting product mrp =0--

DELETE FROM zepto
WHERE mrp = 0;


--convert paise to rupees

UPDATE zepto
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

SELECT mrp, discountedSellingPrice
FROM zepto
FETCH FIRST 10 ROWS ONLY;

--data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.

SELECT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
FETCH FIRST 10 ROWS ONLY;

--Q2.What are the Products with High MRP but Out of Stock

SELECT name, mrp
FROM zepto
WHERE outOfStock = 1 AND mrp > 300
ORDER BY mrp DESC;

--Q3.Calculate Estimated Revenue for each category

SELECT category,
       SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue DESC;


-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.

SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
FETCH FIRST 5 ROWS ONLY;

-- Q6. Find the price per gram for products above 100g and sort by best value.

SELECT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

--Q7.Group the products into categories like Low, Medium, Bulk.

SELECT name, weightInGms,
       CASE
           WHEN weightInGms < 1000 THEN 'Low'
           WHEN weightInGms < 5000 THEN 'Medium'
           ELSE 'Bulk'
       END AS weight_category
FROM zepto;

--Q8.What is the Total Inventory Weight Per Category 

SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC;
