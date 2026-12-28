
# 🏦 Bank Customer Transaction Analysis

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Data Analytics](https://img.shields.io/badge/Data_Analytics-Project-blue?style=for-the-badge)

## 📌 Project Overview

This project focuses on analyzing bank customer transaction data using MySQL and Power BI 
to understand customer behaviour, transaction patterns, account balances and geographical performance.

The project covers data preparation, exploratory data analysis (EDA), advanced SQL querying, business analysis and interactive dashboard development.

The main objective is to transform raw banking data into meaningful business insights that can support data-driven decision-making.

---

## 🎯 Business Objectives

- Analyze overall banking transaction performance.
- Identify high-value customers and transactions.
- Understand customer transaction behaviour.
- Identify top-performing geographical locations.
- Analyze gender-wise transaction patterns.
- Evaluate customer account balances.
- Analyze monthly and hourly transaction trends.
- Identify repeat customers.
- Generate actionable business insights.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| MySQL | Data querying and analysis |
| MySQL Workbench | SQL development and execution |
| Power BI | Dashboard development |
| CSV | Dataset storage |
| SQL | Data manipulation and business analysis |

---

## 📂 Dataset Information

The dataset contains banking transaction records with the following attributes:

| Column | Description |
|--------|-------------|
| TransactionID | Unique transaction identifier |
| CustomerID | Unique customer identifier |
| CustomerDOB | Customer date of birth |
| CustGender | Customer gender |
| CustLocation | Customer location |
| CustAccountBalance | Customer account balance |
| TransactionDate | Date of transaction |
| TransactionTime | Time of transaction |
| TransactionAmount_INR | Transaction amount in INR |

---

## 🔄 Project Workflow

1. Dataset collection and database creation
2. Data inspection and validation
3. Data cleaning and preparation
4. Exploratory Data Analysis (EDA)
5. Advanced SQL analysis
6. Business analysis
7. View and stored procedure implementation
8. Power BI dashboard development
9. Business insights and recommendations

---

## 🧹 Data Cleaning & Preparation

- Checked for duplicate transaction IDs.
- Identified blank and invalid transaction amount values.
- Converted transaction amounts into DECIMAL format.
- Handled blank transaction amount values.
- Checked missing account balance values.
- Used date conversion functions for time-based analysis.
- Created a customer summary table for customer-level analysis.

---

## 📊 Key Performance Indicators (KPIs)

- Total Transactions
- Total Transaction Amount
- Average Transaction Amount
- Unique Customers
- Average Account Balance
- High-Value Transactions
- Top Locations by Transaction Value
- Gender-wise Transaction Distribution

---

## 🔍 SQL Analysis

### 1. Basic Filtering

- Filtering transactions by amount, gender and location.
- Identifying top 10 transactions.
- Counting unique customers.
- Checking duplicate transaction IDs.

### 2. Aggregate Functions

- SUM, AVG, COUNT and MAX.
- Location-wise transaction analysis.
- Gender-wise account balance analysis.
- Average transaction amount by location.

### 3. CASE WHEN

- Categorizing transactions into Low, Medium and High.
- Classifying account balances.
- Analyzing gender distribution by location.

### 4. Joins

- Created a customer summary table.
- Combined transaction records with customer-level summaries.
- Analyzed customer transaction frequency and value.

### 5. Subqueries

- Identified above-average transactions.
- Identified maximum transaction amounts by location.
- Compared transactions against location averages.

### 6. CTEs and Window Functions

- Ranked customers by total transaction value.
- Ranked transactions within each location.
- Calculated running transaction totals.
- Used RANK, DENSE_RANK and ROW_NUMBER.

### 7. LEAD and LAG

- Compared current transactions with previous transactions.
- Compared current transactions with subsequent transactions.

### 8. Business Analysis

- Identified top 10 customers by transaction value.
- Identified repeat customers.
- Analyzed top locations by transaction value.
- Calculated location-wise percentage contribution.
- Analyzed gender-wise transaction behaviour.

---

## 🗂️ SQL Views

Created reusable views to simplify business analysis and reporting.

### Location Summary View

The `location_summary` view provides a summarized representation of location-level transaction data for further analysis.

### Benefits

- Reduces repetitive SQL queries.
- Simplifies reporting.
- Improves query readability.
- Supports reusable business analysis.

---

## ⚙️ Stored Procedures

Three stored procedures were created to perform reusable, parameterized business analysis.

| Stored Procedure | Purpose |
|------------------|---------|
| Highvaluetransactions | Retrieves transactions above or equal to a specified amount |
| Transaction_summary | Calculates transaction statistics within a specified date range |
| TransactionByLocation | Retrieves transaction records for a specified location |

### Example Execution

```sql
CALL Highvaluetransactions(15000);

CALL Transaction_summary('2022-08-01', '2022-09-30');

CALL TransactionByLocation('MUMBAI');
```

---

## 📈 Power BI Dashboard

An interactive Transaction Analytics Dashboard was developed to visualize banking performance and customer insights.

### Dashboard KPIs

- Total Transactions
- Total Transaction Amount
- Average Transaction Amount
- Unique Customers

### Dashboard Visualizations

- Monthly Transaction Trend
- Top Locations by Transaction Value
- Customer Gender Distribution
- Account Balance Distribution
- Hourly Transaction Analysis
- Transaction Amount Distribution
- Key Business Insights

### Interactive Filters

- Date Range
- Currency
- Location

### Dashboard Preview

![Transaction Analytics Dashboard](Dashboard/Bank%20Dashboard.png)

---

## 💡 Key Business Insights

- Mumbai leads the displayed locations in transaction value.
- Male customers represent the larger share of the displayed gender distribution.
- A significant proportion of account balances fall within the below-50K category.
- Transaction activity varies across different hours of the day.
- Transaction amounts vary across customer segments and locations.

---

## 💼 Business Recommendations

- Focus customer engagement strategies on high-value locations.
- Monitor high-value transactions for further review.
- Develop targeted banking offers for different customer segments.
- Improve service availability during peak transaction hours.
- Explore growth opportunities in lower-performing locations.
- Encourage repeat customer engagement.

---

## 📁 Project Structure

```text
Bank-Customer-Transaction-Analysis-SQL/
│
├── README.md
├── bank_transactions.csv
├── Data_setup.sql
├── Basic Filters.sql
├── Aggregation functions.sql
├── Case When.sql
├── join.sql
├── Subqueries.sql
├── Windows function and CTE.sql
├── Lead and Lag.sql
├── Business Analysis.sql
├── Views.sql
├── Stored_Procedures.sql
│
└── Dashboard/
    ├── Bank_Transaction_Dashboard.pbix
    └── Bank_Transaction_Dashboard.png
```

---

## 🚀 How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download or clone this repository.
3. Create the database using `Data_setup.sql`.
4. Import the CSV dataset into the database.
5. Execute the data preparation queries.
6. Run the SQL analysis files.
7. Create the views and stored procedures.
8. Open the Power BI dashboard using Power BI Desktop.

---

## 🧠 Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- Advanced SQL
- Business Analysis
- Data Aggregation
- Joins and Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Views
- Stored Procedures
- Data Visualization
- Dashboard Development
- Business Insight Generation

---

## 📝 Conclusion

This project demonstrates how MySQL and Power BI can be used together
to analyze banking transaction data and generate meaningful business insights.

By combining advanced SQL techniques with interactive data visualization, the project provides a comprehensive
understanding of customer behaviour, transaction performance and geographical trends.

---

## 👩‍💻 Author

**Pratishtha Soni**

Aspiring Data Analyst

- SQL
- Power BI
- Excel
- Tableau
- Python

---

⭐ If you found this project useful, consider giving it a star.
