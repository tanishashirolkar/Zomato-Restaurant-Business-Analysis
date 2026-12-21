# Zomato Restaurant Business Analysis Using Python, MySQL & Power BI

## 1. Project Overview

This project focuses on analysing Zomato restaurant data from Bangalore to understand restaurant distribution, customer ratings, restaurant categories, and business performance across different locations.

The objective is to transform raw restaurant data into meaningful business insights using Python, MySQL, and Power BI.

## 2. Project Objectives

- Analyse restaurant distribution across Bangalore locations.
- Identify popular restaurant categories.
- Understand customer ratings and voting patterns.
- Identify high-performing and underperforming restaurants.
- Compare restaurant performance across different locations.
- Generate actionable business insights and recommendations.

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation |
| Jupyter Notebook | Python analysis |
| MySQL | Database creation and SQL analysis |
| MySQL Workbench | Database management |
| Power BI | Data visualization and dashboard development |
| VS Code | Project documentation and file management |
| GitHub | Project version control and portfolio |


##  Database Schema

The project uses a relational database in MySQL, connected to Power BI for data modelling and visualization.

The data model contains five tables:

- **restaurants** – Stores restaurant details.
- **locations** – Stores unique restaurant locations.
- **restaurant_types** – Stores restaurant category information.
- **restaurant_type_mapping** – Connects restaurants with their categories.
- **restaurant_ratings** – Stores restaurant ratings and customer votes.

The tables are connected using relationships based on their common IDs.

![Zomato Database Schema](./screenshots/database_schema.png)


## 4. Dataset Description

The project uses Zomato restaurant data from Bangalore.

The original dataset contains approximately 51,717 records.

The dataset includes information such as:
- Restaurant names
- Restaurant locations
- Restaurant types
- Customer ratings
- Customer votes
- Restaurant addresses

The data was cleaned and prepared before being loaded into MySQL for business analysis.

## 5. Project Workflow

### Step 1: Data Cleaning Using Python
- Loaded the raw dataset using Pandas.
- Performed data cleaning and preprocessing.
- Handled missing and inconsistent values.
- Prepared the cleaned dataset for database analysis.

### Step 2: Database Creation Using MySQL
Created a relational database named `zomato_analysis`.

The database contains tables for:
- Restaurants
- Locations
- Restaurant types
- Restaurant type mapping
- Restaurant ratings
- Staging data and other supporting tables

### Step 3: SQL Business Analysis

Performed 16 planned business analysis questions using SQL.

Key SQL concepts used include:
- SELECT and WHERE
- GROUP BY and ORDER BY
- Aggregate functions
- HAVING
- JOIN operations
- CASE statements
- COUNT DISTINCT
- Data filtering and sorting

## SQL Business Analysis

The project includes three modules of SQL-based business analysis:

- **Module 1 – Restaurant Performance Analysis:** Restaurant distribution, ratings, customer votes and location-wise performance.
- **Module 2 – Restaurant Market & Business Operations:** Category popularity, category diversity and customer engagement across locations.
- **Module 3 – Business Insights & Recommendations:** Identification of high-performing restaurants, underperforming restaurants and locations requiring improvement.

### Key SQL Analysis Results

#### 1. Location Analysis
![Location Analysis](screenshots/SQL_Analysis/sql_location_analysis.png)

#### 2. Restaurant Rating Distribution
![Rating Analysis](screenshots/SQL_Analysis/sql_rating_analysis.png)

#### 3. Restaurant Category Analysis
![Category Analysis](screenshots/SQL_Analysis/sql_category_analysis.png)

#### 4. Restaurant Category Diversity
![Category Diversity](screenshots/SQL_Analysis/sql_category_diversity.png)

#### 5. Customer Votes by Location
![Customer Votes](screenshots/SQL_Analysis/sql_customer_votes.png)

#### 6. Business Improvement Opportunities
![Business Improvement](screenshots/SQL_Analysis/sql_business_improvement.png)

#### 7. Top-Rated Restaurants
![Top Restaurants](screenshots/SQL_Analysis/sql_top_restaurants.png)

#### 8. Underperforming Restaurants
![Underperforming Restaurants](screenshots/SQL_Analysis/sql_underperforming_restaurants.png)

#### 9. Overall Location Performance
![Location Performance](screenshots/SQL_Analysis/sql_location_performance.png)

### Step 4: Power BI Dashboard

Connected the MySQL database to Power BI and imported the main analytical tables.

Dashboard development is currently in progress.

Planned dashboard sections:

1. Business Overview
2. Location Analysis
3. Restaurant Rating Analysis
4. Restaurant Category Analysis

## 6. Key Business Insights

Some important findings from the SQL analysis include:

- Whitefield had the highest number of restaurants among the analysed locations.
- Quick Bites was the most common restaurant category.
- Byg Brewski Brewing Company received a rating of 4.9 with 16,832 votes.
- Lavelle Road had one of the highest average location ratings at approximately 4.07.
- Quick Bites had a relatively high restaurant count but an average rating of approximately 3.53.

These findings help understand restaurant distribution, customer preferences, and differences in business performance.

## 7. Project Folder Structure

```text
Zomato_SQL_Case_Study/
│
├── dataset/
│   ├── raw/
│   └── processed/
│
├── Documentation/
│   └── Project_Overview.md
│
├── PowerBI_Dashboard/
│   └── Zomato_Business_Analysis.pbix
│
├── PythonCode/
│   └── Zomato_Processed.ipynb
│
├── sql/
│   ├── 01_Data_Preparation.sql
│   └── 02_Business_Analysis.sql/
│
├── screenshots/
│
└── README.md
```

## 8. Project Outcome

This project demonstrates an end-to-end data analytics workflow, starting from raw data cleaning and database preparation to SQL-based business analysis and Power BI visualization.

It provides practical experience in data preprocessing, relational database management, analytical SQL queries, and business insight generation.

## 9. Future Improvements

- Complete the interactive Power BI dashboard.
- Add dashboard screenshots and visual insights.
- Improve the presentation of business recommendations.
- Publish the completed project as a GitHub portfolio project.

---

**Project:** Zomato Restaurant Business Analysis  
**Domain:** Data Analytics  
**Tools:** Python | MySQL | Power BI | GitHub
