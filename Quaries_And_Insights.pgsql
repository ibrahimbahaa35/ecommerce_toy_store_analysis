--Question 1 
--What is the product that has the highest number of orders?


SELECT p.product_name, COUNT(o.order_id) AS total_orders
FROM products p
JOIN orders o ON p.product_id = o.primary_product_id
GROUP BY p.product_name
ORDER BY total_orders DESC;

/*
     --Key insight to question 1:
     --The product who is the highest number of orders is 'The Original Mr. Fuzzy'
     --which exceeded more than 70% of the total orders.
*/

--Question 2 
--For the product which has the highest number of orders, what is the number of pageviews per session for the sessions that led to an order of that product?
WITH top_product AS (
    SELECT p.product_id
    FROM products p 
    JOIN orders o ON p.product_id = o.primary_product_id
    GROUP BY p.product_id
    ORDER BY COUNT(o.order_id) DESC
    LIMIT 1
) 
   SELECT website_sessions.website_session_id, COUNT(website_pageviews.website_pageview_id) AS pageviews_per_session
   FROM website_sessions
   JOIN orders ON website_sessions.website_session_id = orders.website_session_id
   JOIN top_product ON orders.primary_product_id = top_product.product_id
   LEFT JOIN website_pageviews ON website_sessions.website_session_id = website_pageviews.website_session_id
   GROUP BY website_sessions.website_session_id
   ORDER BY pageviews_per_session DESC;

   /*
     --Key insight to question 2:
     --Website pageviews for this product has a wide range of pageviews per session,
     --as each user has a different behaviour, beginning from the highest pageviews which 
     --are ranged from 21 to 10 pageviews per session, and many users has 1 to 5 
     --pageviews per session, which indicates that this product has a massive popularity for 
     --many customers
     
*/

--Question 3
--What is the product that has the most refunds at the first quarter of all years ?
WITH first_quarter_refunds AS (
    SELECT p.product_id, COUNT(oir.order_item_refund_id) AS total_refunds
    FROM products p 
    JOIN orders o ON p.product_id = o.primary_product_id
    JOIN order_item_refunds oir ON o.order_id = oir.order_id
    WHERE EXTRACT(MONTH FROM o.created_at) IN (1,2,3)
    GROUP BY p.product_id
)
 SELECT p.product_name, total_refunds
 FROM first_quarter_refunds fqr JOIN products p
 ON p.product_id = fqr.product_id
 GROUP BY total_refunds, p.product_name
 ORDER BY total_refunds DESC
 LIMIT 1;
 /*
     --Key insight to question 3:
     --The product with the most refunds in the first quarter is 'The Original Mr. Fuzzy'
     --which had over 100 refunds during this period despite being the most popular product.
     --Which may indicates that there are some quality issues or the product is being used frequently 
     --is expired.
*/

--Question 4
--What is the most common source in this store to traffic the performance of the orders?
SELECT utm_source, COUNT(user_id) AS total_users
FROM website_sessions
GROUP BY utm_source
ORDER BY total_users DESC
LIMIT 1;

 /*
     --Key insight to question 4:
     --Google search is the most common source for traffic in this store as many users 
     --Use google for entering the home page of the store and the more google search in this online store 
     --the more chance that the store will be in trending search results which will help in 
     --attracting more customers and increasing the performance of the store.
*/

--Question 5
--What is the season of the year that has the least total orders?
SELECT 
    CASE 
        WHEN EXTRACT(MONTH FROM created_at) IN (12, 1, 2) THEN 'Winter'
        WHEN EXTRACT(MONTH FROM created_at) IN (3, 4, 5) THEN 'Spring'
        WHEN EXTRACT(MONTH FROM created_at) IN (6, 7, 8) THEN 'Summer'
        WHEN EXTRACT(MONTH FROM created_at) IN (9, 10, 11) THEN 'Autumn'
        ELSE 'Unknown'
    END AS season, 
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY 1 
ORDER BY total_orders ASC
LIMIT 1;

 /*
     --Key insight to question 5:
     --Summer season has the least total orders each year 
     --and this may be due to the summer vacation or the hot weather
*/

--Question 6
--Which is the device type that has the highest sessions related to google search ?
SELECT device_type, COUNT(website_session_id) AS total_sessions
FROM website_sessions
WHERE utm_source = 'gsearch'
GROUP BY device_type
ORDER BY total_sessions DESC
LIMIT 1;

/*
     --Key insight to question 6:
     --Desktop devices have the highest sessions related to google search.
    --And this may be due to the better UI and better user experience on Google on
    --computers than on mobile devices for many users.
*/

--Question 7
--What is the average cost of goods per each product and from that what is the highest ?
SELECT p.product_name, AVG(o.cogs_used) AS average_cost_of_goods
FROM products p 
JOIN orders o  ON p.product_id = o.primary_product_id
GROUP BY p.product_name
ORDER BY average_cost_of_goods DESC;

/*
     --Key insight to question 7:
     --Despite the dominance of 'The Original Mr. Fuzzy' product's popularity,
     --it is not the highest average cost of goods and the highest is 'The Original Love Bear'
     --which may be due to the quality of goods and materials used in the production 
     --of this product, which indicates that the price is the highest amoung the 
     --rest of all products in this store.
*/

--Question 8
--What is the product that has the highest number of orders on which the product is campaigned with a brand ?
SELECT p.product_name, COUNT(o.order_id) AS total_orders
FROM products p
JOIN orders o ON p.product_id = o.primary_product_id
WHERE o.website_session_id IN (
    SELECT website_session_id
    FROM website_sessions
    WHERE utm_campaign = 'brand'
)
GROUP BY p.product_name
ORDER BY total_orders DESC
LIMIT 1;

/*
     --Key insight to question 8:
     --The product with the highest number of orders that is campaigned with a brand is 'The Original Mr. Fuzzy'
     --which indicates that this product is the most popular product in this store and it is the most campaigned product with a brand.
*/



