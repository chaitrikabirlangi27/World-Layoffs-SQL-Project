# World Layoffs Data Cleaning and Exploratory Data Analysis Using SQL

## Project Overview

This project focuses on cleaning and analyzing the World Layoffs dataset using MySQL. The objective was to transform raw data into a clean and reliable dataset and then perform exploratory data analysis (EDA) to identify trends, patterns, and insights related to layoffs across companies, industries, countries, and years.

## Tools Used

* MySQL Workbench
* SQL
* GitHub

## Dataset

The dataset contains information about company layoffs, including:

* Company Name
* Location
* Industry
* Total Employees Laid Off
* Percentage of Workforce Laid Off
* Date
* Company Stage
* Country
* Funds Raised

## Data Cleaning Process

The following data cleaning steps were performed:

### 1. Remove Duplicate Records

* Identified duplicate rows using ROW_NUMBER()
* Removed duplicate records from the dataset

### 2. Standardize Data

* Trimmed extra spaces from company names
* Standardized industry names
* Standardized country names
* Converted date column to proper DATE format

### 3. Handle Null and Blank Values

* Replaced blank values with NULL
* Populated missing industry values where possible
* Identified incomplete records

### 4. Remove Unnecessary Data

* Removed records with insufficient layoff information
* Dropped temporary columns used during cleaning

## Exploratory Data Analysis (EDA)

The following analyses were performed:

* Companies with the highest layoffs
* Countries most affected by layoffs
* Industry-wise layoff analysis
* Year-wise layoff trends
* Monthly layoff trends
* Rolling total layoffs over time
* Top companies by layoffs each year

## Key Insights

* Several technology companies experienced significant layoffs.
* The United States recorded the highest number of layoffs.
* Certain industries were impacted more heavily than others.
* Layoffs increased significantly during specific years and months.

## Project Structure

World-Layoffs-SQL-Project

├── Dataset

├── SQL Scripts

│ ├── 01_Data_Cleaning.sql

│ └── 02_EDA.sql

├── Screenshots

│ ├── 01_Raw_Dataset.png

│ ├── 02_Cleaned_Dataset.png

│ ├── 03_Top_Companies_Layoffs.png

│ ├── 04_Country_Wise_Layoffs.png

│ └── 05_Yearly_Layoff_Trend.png

└── README.md

## Screenshots

Screenshots of important queries and outputs are available in the Screenshots folder.

## Learning Outcomes

Through this project, I gained hands-on experience in:

* SQL Data Cleaning
* Exploratory Data Analysis
* Window Functions
* Common Table Expressions (CTEs)
* Aggregate Functions
* Data Standardization Techniques
* GitHub Project Documentation

## Acknowledgement

This project was completed as part of SQL learning and practice using the World Layoffs dataset. The project structure and learning approach were inspired by Alex The Analyst's SQL portfolio projects.


