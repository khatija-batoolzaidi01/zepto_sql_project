🛒 Zepto E-Commerce Inventory & Pricing Analysis (SQL)


📌 Project Overview

This project explores product pricing, discount strategies, inventory availability, and category performance using a real-world Zepto quick-commerce dataset sourced from Kaggle. Using MySQL, the raw product catalog is cleaned, standardized, and queried to uncover actionable business insights for retail inventory management and pricing optimization.

📂 Dataset Overview

The dataset contains 3,700+ product listings across 11 grocery and household categories (Fruits & Vegetables, Cooking Essentials, Munchies, Dairy, Bread & Batter, Beverages, Packaged Food, Ice Cream & Desserts, Chocolates & Candies, Meats, Fish & Eggs, Biscuits, Personal Care, Paan Corner, Home & Cleaning, and Health & Hygiene).

Schema Description


Column Name	Data Type	Description
Category
	VARCHAR	Product department/aisle classification
name
	VARCHAR	Product name and brand
mrp
	INT	Maximum Retail Price (stored in paise, i.e., ₹1 = 100)
discountPercent
	INT	Percentage discount offered on MRP
availableQuantity
	INT	Current stock units available in inventory
discountedSellingPrice
	INT	Final selling price after discount (stored in paise)
weightInGms
	INT	Net weight of the item in grams
outOfStock
	BOOLEAN	Stock status (TRUE = Out of Stock, FALSE = In Stock)
quantity
	INT	Pack size / unit count per SKU


🧹 Data Cleaning & Preparation

Before running business queries, the following data quality steps were performed in SQL:
1. Currency Conversion: Converted mrp and discountedSellingPrice from paise to Indian Rupees (₹) by dividing by 100.0.
2. Zero-Price & Anomaly Filtering: Identified and handled invalid records where mrp = 0 or weightInGms = 0.
3. Cross-Category Duplicate Check: Handled overlapping product entries listed across multiple categories (e.g., items appearing under both Cooking Essentials and Munchies).
4. Whitespace Trimming: Cleaned trailing spaces in product name values.

🔍 Key Business Questions Answered

• Top Discounted Products: Which products offer the highest discount percentages (up to 50%–51% off) for promotional campaigns?
• Stockout Risk Analysis: Which high-MRP items are currently outOfStock = TRUE, representing potential lost revenue?
• Category Revenue Potential: What is the estimated total inventory value (discountedSellingPrice * availableQuantity) across each product category?
• Price-per-Gram Value Analysis: Which products offer the best value per gram (discountedSellingPrice / weightInGms) for bulk buyers?
• Low-Stock Alerts: Which in-stock items have critically low inventory (availableQuantity <= 1) and require immediate restocking?

🛠️ Tools & SQL Concepts Used

• Database: MySQL / MySQL Workbench
• SQL Techniques: Aggregations (SUM, AVG, COUNT), GROUP BY & HAVING, CASE statements, Window Functions (RANK(), DENSE_RANK()), Common Table Expressions (CTEs), and Data Cleaning functions (TRIM, CAST).

🚀 How to Run This Project

1. Clone this repository to your local machine.
2. Create a database in MySQL (CREATE DATABASE zepto_analysis;).
3. Import the CSV dataset into a products table using the MySQL Workbench Table Data Import Wizard.
4. Execute the scripts in zepto_analysis.sql to reproduce the data cleaning and business insights.
