# Zomato Restaurant Business Analysis Using Python, MySQL & Power BI

## 1. Project Overview

This project focuses on analyzing Zomato restaurant data to understand restaurant performance, customer ratings, restaurant categories and location-wise business trends.

The project uses Python for initial data cleaning and preprocessing, MySQL for database management and SQL-based business analysis, and Power BI for creating interactive dashboards.

The main objective is to convert raw restaurant data into meaningful business insights that can help understand restaurant performance and customer preferences.

## 2. Business Problem Statement

The restaurant industry has a large amount of data related to restaurant locations, ratings, customer votes and restaurant categories.

However, raw data alone does not provide clear business insights.

The business needs to understand:

- Which locations have the highest number of restaurants?
- Which locations have better average customer ratings?
- Which restaurant categories are most common?
- Which restaurants have the highest and lowest ratings?
- Which locations have a higher number of underperforming restaurants?
- How do customer votes and ratings vary across locations?

This project addresses these questions by analyzing restaurant data using SQL and presenting the findings through interactive Power BI dashboards.

## 3. Project Objective

- Clean and organize raw restaurant data.
- Design a relational database using MySQL.
- Perform SQL queries to answer business questions.
- Identify restaurant performance and location-wise trends.
- Analyze customer ratings and restaurant categories.
- Build an interactive Power BI dashboard.
- Present meaningful business insights and recommendations.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Initial data cleaning and preprocessing |
| Pandas | Data manipulation |
| MySQL | Database management |
| SQL | Business analysis |
| Power BI | Interactive data visualization |
| GitHub | Project documentation and portfolio |



# 5. Dataset Description

The project uses a Zomato restaurant dataset containing information about restaurants in Bangalore.

The dataset includes details such as:

- Restaurant names
- Restaurant URLs
- Restaurant addresses
- Locations
- Restaurant types and categories
- Customer ratings
- Customer votes

The original dataset was processed using Python before being imported into MySQL for further analysis.

## 6. Database Structure

A relational database named `zomato_analysis` was created in MySQL.

The database contains the following main tables:

| Table Name | Purpose |
|---|---|
| staging_zomato | Stores the imported source dataset |
| restaurants | Stores restaurant details |
| locations | Stores unique restaurant locations |
| restaurant_types | Stores restaurant categories |
| restaurant_type_mapping | Connects restaurants with their categories |
| restaurant_ratings | Stores restaurant ratings and votes |

## 7. Table Relationships

The database uses relationships between tables to organize restaurant information.

**1. Locations → Restaurants**

One location can have multiple restaurants.

**2. Restaurants → Restaurant Ratings**

Restaurant ratings are linked using restaurant_id.

**3. Restaurants → Restaurant Type Mapping**

The mapping table connects restaurants with their restaurant categories.

**4. Restaurant Types → Restaurant Type Mapping**

The mapping table connects restaurant categories with restaurants.

This structure allows restaurant information to be analyzed using SQL JOIN operations.

## 8. Database Design Objective

The main purpose of creating this relational database was to:

- Organize restaurant information into separate tables.
- Reduce unnecessary data duplication.
- Establish relationships using primary and foreign keys.
- Make SQL queries easier to manage.
- Support business analysis and Power BI visualization.


# 9. Data Cleaning & Preprocessing

Data cleaning was performed using Python and MySQL to improve data quality and prepare the dataset for business analysis.

## 9.1 Python Data Cleaning

Python libraries such as Pandas and NumPy were used for initial data preprocessing.

The following operations were performed:

- Inspected the dataset and its structure.
- Checked missing and null values.
- Identified duplicate records.
- Cleaned and standardized data.
- Handled inconsistent values.
- Prepared the cleaned dataset for database import.

## 9.2 SQL Data Cleaning

After importing the dataset into MySQL, additional checks and data preparation were performed.

The following operations were carried out:

- Created separate tables for restaurants, locations, restaurant types and ratings.
- Identified duplicate restaurant records.
- Checked missing restaurant names and addresses.
- Standardized location names using TRIM().
- Mapped restaurant locations with location IDs.
- Extracted restaurant categories and created category mappings.
- Checked restaurant rating and vote information.
- Verified relationships between database tables.

## 9.3 Data Validation

After cleaning and organizing the data, SQL queries were used to validate the database.

Validation included:

- Checking total records in tables.
- Checking unique restaurants.
- Checking duplicate restaurant entries.
- Checking missing location mappings.
- Verifying restaurant category mappings.
- Checking rating records.

These checks helped ensure that the database was ready for business analysis.

## 9.4 Outcome

The cleaning and preprocessing process helped transform the raw restaurant dataset into an organized relational database suitable for SQL analysis and Power BI visualization.


# 10. SQL Business Analysis

After completing database preparation and validation, SQL was used to answer business-related questions and identify useful insights from the Zomato restaurant dataset.

A total of 16 planned business analysis questions were covered.

## 10.1 Business Analysis Performed

The analysis covered the following areas:

**1. Restaurant Distribution Analysis**
- Identified locations with the highest number of restaurants.
- Compared restaurant distribution across different locations.

**2. Restaurant Rating Analysis**
- Calculated average restaurant ratings.
- Identified highly rated and low-rated restaurants.
- Studied the overall distribution of restaurant ratings.

**3. Restaurant Category Analysis**
- Identified the most common restaurant categories.
- Compared restaurant categories across locations.
- Analyzed average ratings by restaurant category.

**4. Location Performance Analysis**
- Compared average ratings across locations.
- Identified locations with more highly rated restaurants.
- Identified locations with more low-rated restaurants.

**5. Customer Engagement Analysis**
- Analyzed customer votes across restaurants.
- Identified restaurants receiving the highest number of customer votes.
- Compared customer engagement across different locations.

## 10.2 SQL Concepts Used

The following SQL concepts were used:

- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT(), SUM(), AVG()
- JOIN operations: INNER JOIN and LEFT JOIN
- Subqueries
- CASE WHEN statements
- COUNT(DISTINCT)
- String functions such as TRIM() and LOWER()
- LIMIT

## Key Business Findings

The SQL analysis of Zomato Bangalore restaurant data revealed the following insights:

### 1. Restaurant Distribution
- Whitefield had the highest number of restaurants, with 886.
- Electronic City, BTM and HSR were also among the locations with a large restaurant presence.
- Restaurant distribution varied significantly across Bangalore locations.

### 2. Restaurant Ratings
- Lavelle Road recorded an average rating of 4.07 among the displayed locations.
- Sankey Road followed with an average rating of 4.04.
- The majority of restaurants fell into the average rating category (3.0–3.9).

### 3. Restaurant Category Analysis
- Quick Bites was the most common category, with 5,458 restaurants.
- Casual Dining was the second most common category, with 2,602 restaurants.
- Microbreweries recorded the highest average category rating of 4.39 in the category rating analysis.

### 4. Customer Engagement
- Byg Brewski Brewing Company received 16,832 customer votes.
- Toit received 14,956 votes.
- Truffles received 14,726 votes.
- Customer votes varied considerably across restaurants.

### 5. Restaurant Performance
- Indiranagar had 188 highly rated restaurants in the location performance analysis.
- Lavelle Road recorded 35 highly rated restaurants in the same comparison.
- Some locations had a comparatively lower average rating and could benefit from improvements in customer experience.

## Business Recommendations

Based on the analysis, the following recommendations were identified:

- **Improve customer experience:** Restaurants in lower-rated locations should focus on service quality and customer satisfaction.
- **Study successful restaurants:** Highly rated restaurants can provide useful examples of customer experience and business performance.
- **Understand market demand:** Popular categories such as Quick Bites and Casual Dining represent important segments of the restaurant market.
- **Evaluate expansion opportunities:** Restaurant distribution and category diversity can help businesses understand competition across locations.
- **Monitor customer engagement:** Ratings and votes can help restaurants understand customer feedback and engagement.

*Note: These findings are based on the available Zomato Bangalore dataset and the SQL analysis performed in this project.*

## 10.4 Business Recommendations

Based on the findings:

- Restaurants in locations with lower average ratings can focus on improving customer experience.
- Businesses can study highly rated restaurants to understand factors contributing to better customer feedback.
- Restaurant owners can use customer votes and ratings to understand customer engagement.
- Businesses can compare restaurant categories to identify popular market segments.
- Location-wise analysis can help businesses understand competition before expanding.

## 10.5 Conclusion of SQL Analysis

SQL helped transform the organized restaurant database into meaningful business insights.

The analysis provided an understanding of restaurant distribution, customer ratings, restaurant categories and location-wise performance.

These findings will be used to develop interactive Power BI dashboards.


# 11. Project Conclusion

The Zomato Restaurant Business Analysis project demonstrates how data analytics tools can be used to convert raw restaurant data into meaningful business insights.

Python was used for initial data cleaning and preprocessing. MySQL was used to organize the data into relational tables and perform business analysis using SQL queries.

The analysis helped identify restaurant distribution, customer ratings, popular restaurant categories and location-wise performance.

The project will also include an interactive Power BI dashboard to present these findings visually and make business insights easier to understand.

Overall, this project demonstrates practical knowledge of data cleaning, database management, SQL analysis and data visualization.

# 12. Power BI Dashboard Planning

Power BI will be used to create an interactive dashboard based on the analyzed restaurant data.

## Planned Dashboard Pages

### Page 1: Business Overview
- Total restaurants
- Average restaurant rating
- Total customer votes
- Restaurant distribution

### Page 2: Location Analysis
- Restaurants by location
- Average ratings by location
- Top restaurant locations
- Location-wise performance comparison

### Page 3: Restaurant Rating Analysis
- Rating distribution
- Highly rated restaurants
- Low-rated restaurants
- Top and bottom-rated restaurants

### Page 4: Restaurant Category Analysis
- Restaurant count by category
- Average rating by category
- Popular restaurant categories
- Category-wise comparison

## Planned Power BI Features

- KPI Cards
- Bar Charts
- Column Charts
- Donut Charts
- Tables and Matrix Visuals
- Slicers and Filters
- DAX Measures

## Expected Outcome

The final dashboard will provide an interactive way to explore restaurant performance, customer ratings, restaurant categories and location-wise trends.

