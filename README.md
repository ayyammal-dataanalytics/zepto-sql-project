# Zepto SQL Analysis Project

## Project Overview
This project analyzes Zepto product data using SQL.  
The goal is to clean the data and extract useful business insights.

## Dataset
- File: zepto.xlsx  
- Contains product details like category, price, discount, stock, and weight.

## Data Cleaning
- Checked total rows
- Verified NULL values
- Removed products with MRP = 0
- Converted price from paise to rupees
- Checked duplicate product names

## Analysis Performed
- Top 10 products with highest discount
- High MRP products that are out of stock
- Estimated revenue by category
- Products with MRP > 500 and low discount
- Top 5 categories with highest average discount
- Price per gram calculation
- Weight-based product grouping
- Total inventory weight per category

## Tools Used
- Oracle SQL
- VS Code
- GitHub

## Files in This Project
- zepto_analysis.sql
- zepto.xlsx
