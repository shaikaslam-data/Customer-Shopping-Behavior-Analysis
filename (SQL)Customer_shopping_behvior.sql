/*Analyze total revenue contribution segmented by customer gender to compare purchasing behavior 
    between male and female customers.*/

		SELECT gender,
			  sum(purchase_amount_usd) AS total_revenue 
		FROM customer
		GROUP BY gender
		ORDER BY total_revenue DESC


/* Identify customers who applied a discount and still exceeded the overall average purchase amount 
   to evaluate high-value discounted transactions.*/

	SELECT customer_id,purchase_amount_usd
	FROM customer
	WHERE discount_applied = 'YES' AND 
		  purchase_amount_usd > (SELECT avg(purchase_amount_usd) FROM customer)


-- Determine the top 5 products with the highest average review ratings to highlight the most positively rated items.

	SELECT top 5
	item_purchased,round(AVg(review_rating),2) AS avg_review_rating
	FROM customer
	GROUP BY item_purchased
	order by avg_review_rating desc


/* Compare the average purchase amounts between Standard and Express shipping methods to analyze 
    spending behavior by delivery preference.*/

	SELECT shipping_type,
		   ROUND(AVG(purchase_amount_usd),2) AS avg_purchase_amount
	FROM customer
	WHERE shipping_type in ('Express','Standard')
	GROUP BY shipping_type
	order by avg_purchase_amount DESC

/* Evaluate whether subscribed customers generate higher value by comparing average spend and
    total revenue between subscribers and non-subscribers.*/


	  SELECT subscription_status,
	         COUNT(customer_id) as total_customer,
			 ROUND(AVG(purchase_amount_usd),2) AS avg_spend_amount ,
			 ROUND(SUM(purchase_amount_usd),2) AS total_spend_amount
	  FROM customer
	  GROUP BY subscription_status
	  ORDER BY avg_spend_amount,total_spend_amount DESC


/* Identify the top 5 products with the highest percentage of purchases where discounts were applied to 
   assess discount-driven demand.*/


	SELECT TOP 5
		 item_purchased,
		(100 * SUM(CASE WHEN discount_applied = 'yes' then 1 else 0 end)/count(customer_id)) AS discount_applied
	FROM customer
	GROUP BY item_purchased
	ORDER BY discount_applied DESC


 /*Segment customers into New, Returning, and Loyal categories based on their total previous
    purchases and calculate the count of customers in each segment.*/

	 SELECT Customer_segment,
			count(*) AS no_of_customer
	 FROM (
		 SELECT previous_purchases,
   		 CASE 
		 WHEN previous_purchases = 1 THEN 'New'
		 WHEN previous_purchases BETWEEN 2 and 10 THEN 'Returning'
		 else 'Royal' 
		 END AS Customer_segment
		 FROM customer) tab1
	GROUP BY Customer_segment
	ORDER BY no_of_customer DESC

	select * from customer


-- Determine the top 3 most purchased products within each category to identify category-wise best-selling items.

SELECT  item_purchased,
        category,
	    total_purchases
FROM (
	SELECT COUNT(customer_id) AS total_purchases,
    item_purchased,
    category,
    ROW_NUMBER() over(PARTITION BY category ORDER BY  COUNT(customer_id) DESC) AS RK
	FROM customer
	GROUP BY item_purchased,category ) tab1
WHERE RK <= 3


/* Analyze whether repeat buyers (more than 5 previous purchases) show a higher likelihood of 
   subscription compared to other customers.*/

	SELECT subscription_status,
		   count(customer_id) AS repeat_buyers
	FROM customer
	WHERE previous_purchases > 5
	group by subscription_status


/* Calculate the revenue contribution of each age group to understand spending patterns 
    across different customer demographics.*/

SELECT age_group,
       sum(purchase_amount_usd) AS total_revenue
FROM customer
group by age_group
Order BY total_revenue DESC







