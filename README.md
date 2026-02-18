
## Business Problem

A leading retail company aims to better understand customer purchasing behavior to improve:
Sales performance
Customer satisfaction
Long-term loyalty
Marketing efficiency
The key business question addressed:
How can the company leverage consumer shopping data to identify trends, improve customer engagement, and optimize marketing and product strategies?

## Tools & Technologies
Python (Pandas, NumPy)
MS SQL Server
Power BI
Git & GitHub

## Customer Shopping Behavior Analysis
This project analyzes customer shopping behavior using transactional data from 3,900 purchases across multiple product categories.
The objective is to uncover insights into spending patterns, customer segmentation, product performance, and subscription behavior to support strategic business decisions.
The analysis was performed using Python for data preparation and MS SQL Server for business analysis, with final insights visualized in Power BI.

## Dataset Summary

Total Records: 3,900
Columns: 18
Data Type: Customer transactional dataset
Key Features:
Customer Demographics: Age, Gender, Location, Subscription Status
Purchase Details: Item Purchased, Category, Purchase Amount, Season, Size, Color
Shopping Behavior:
Discount Applied
Promo Code Used
Previous Purchases
Frequency of Purchases
Review Rating
Shipping Type
Data Quality:
37 missing values in review_rating
Missing values handled using category-wise mean imputation

## Data Preparation (Python)
Data cleaning and preprocessing were performed using Pandas:

Imported dataset and explored structure using .info() and .describe()

Handled missing values in review_rating using category-level mean imputation

Standardized column names to snake_case

Created new features:
age_group (binned age ranges)
purchase_frequency_days

Checked redundancy between discount_applied and promo_code_used
Dropped promo_code_used

Loaded cleaned dataset into MS SQL Server for structured analysis

## SQL Business Analysis

* Structured queries were written in MS SQL Server to answer critical business questions:
Revenue by Gender
Compared total revenue contribution of male vs. female customers.

* High-Spending Discount Users
Identified customers who used discounts but still spent above average.

* Top 5 Products by Rating
Determined highest-rated products based on average review score.

* Shipping Type Comparison
Compared average purchase amounts between Standard and Express shipping.

* Subscribers vs Non-Subscribers
Analyzed differences in average spend and total revenue by subscription status.

* Discount-Dependent Products
Identified products with the highest percentage of discounted purchases.

* Customer Segmentation
Classified customers into:
New
Returning
Loyal

* Top 3 Products per Category
Identified best-selling products within each category.

* Repeat Buyers & Subscription Behavior
Evaluated whether customers with more than 5 purchases are more likely to subscribe.

* Revenue by Age Group
Measured revenue contribution across different age segments.

## Dashboard (Power BI)
An interactive Power BI dashboard was developed to visualize

Revenue distribution

Customer segments

Subscription insights

Shipping behavior comparison

Product performance

This enables stakeholders to explore insights dynamically.

 ## Key Business Insights
Loyal customers significantly contribute to overall revenue.

Subscription status impacts average purchase value.

Certain products are heavily discount-driven.

Express shipping users show different spending behavior.

Specific age groups contribute higher revenue.

## Business Recommendations

Strengthen Subscription Programs with exclusive benefits.

Implement Loyalty Rewards to convert returning customers into loyal ones.

Optimize Discount Strategy to balance revenue and margin.

Promote Top-Rated Products in marketing campaigns.

Target High-Value Age Groups through personalized promotions.
 
