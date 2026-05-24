🧹World_Layoffs — Data Cleaning Project
A data cleaning project using SQL to transform raw, messy data into a structured and analysis-ready dataset.


📁 Project Files
File
Description
layoffs.csv
The original, uncleaned dataset
Data_cleaning.sql
SQL script containing all cleaning steps
layoffs_staging2.csv
The final cleaned and structured dataset



📌 Project Overview
This project focuses on cleaning a raw dataset sourced from Alex the Data Analyst youtube series.

The raw data contained several quality issues that needed to be resolved before any meaningful analysis could be done.


🔍 Problems Found in the Raw Data
Duplicate rows
Inconsistent formatting (e.g. mixed uppercase/lowercase text)
Blank or NULL values in key columns
Extra whitespace in text fields
Incorrectly typed columns (e.g. dates stored as text)



🛠️ Cleaning Steps Performed (SQL)
All cleaning was done in the data_cleaning.sql file. The steps include:

Removed duplicate records using ROW_NUMBER() / DISTINCT
Standardised text columns using UPPER(), LOWER(), TRIM()
Handled NULL and blank values — filled or removed where appropriate
Corrected data types using CAST() or CONVERT()
Renamed columns for clarity and consistency
Deleted ánd dropped 'unnecessary' rows and columns

💾 Tools Used
SQL — MySQL



▶️ How to Use This Project
Clone this repository:

git clone https://github.com/Habibayv28/Data_cleaning.git

Open Data_cleaning.sql in your SQL editor of choice.

Import layoffs.csv into your database as a table.

Run the SQL script step by step to reproduce the cleaning process.

The output should match layoffs_staging2.csv.


📊 Before & After Snapshot
Metric
Raw Data
Cleaned Data
Total Rows
2361
1995
Duplicate Rows
16
0
NULL Values
365
0
Columns
1
0



👤 Author
Habiba Yvonne
https://www.linkedin.com/in/habiba-yvonne-7a58ab1b8/ | https://github.com/Habibayv28


📝 License
This project is open source and available under the MIT License.


