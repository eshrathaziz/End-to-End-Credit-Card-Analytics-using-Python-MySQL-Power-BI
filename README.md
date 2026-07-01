# End-to-End Credit Card Analytics using Python, MySQL & Power BI

## Overview

This project demonstrates an end-to-end data analytics workflow using **Python, MySQL, and Power BI**. The objective is to analyze credit card customer and transaction data, generate business insights, and build an interactive dashboard for business decision-making.

---

## Technologies Used

- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- MySQL
- SQL
- Power BI
- DAX
- Git & GitHub

---

## Project Workflow

### 1. Data Preparation using Python

The data preprocessing and exploratory analysis were performed in Jupyter Notebook.

Tasks completed:

- Imported datasets using Pandas
- Cleaned missing and duplicate values
- Converted columns to appropriate data types
- Created an **Age Group** feature
- Performed Exploratory Data Analysis (EDA)
- Generated summary statistics
- Created visualizations using Matplotlib
- Exported cleaned datasets for SQL and Power BI

---

### 2. Database Management using MySQL

The cleaned datasets were imported into MySQL for analysis.

SQL operations performed:

- Created database and tables
- Imported CSV files using `LOAD DATA LOCAL INFILE`
- Retrieved customer and transaction information
- Used SQL clauses such as:
  - SELECT
  - WHERE
  - GROUP BY
  - ORDER BY
  - DISTINCT
- Applied aggregate functions:
  - SUM()
  - AVG()
  - COUNT()

---

### 3. Power BI Dashboard

An interactive dashboard was developed to visualize key business metrics.

Dashboard includes:

- KPI Cards
- Revenue by Card Category
- Revenue by Customer Occupation
- Revenue by State
- Revenue by Age Group
- Revenue by Gender
- Revenue by Expense Type
- Interactive Slicers
- Cross-filtering between visuals

---

## DAX Measures

The following DAX measures were created:

```DAX
Total Revenue
Total Customers
Average Transaction
Average Credit Limit
Total Interest Earned
Average Satisfaction
```

---

## Business Insights

- Blue card holders generated the highest revenue.
- Revenue varied across different occupations and states.
- Customer spending patterns differed by age group and gender.
- Expense type analysis revealed customer spending behavior.
- Interactive filtering enabled detailed business analysis.

---

## Dashboard Preview

Add your Power BI dashboard screenshot here.

```text
images/dashboard.png
```

```markdown
![Dashboard](images/dashboard.png)
```

---

## Project Structure

```text
Credit-Card-Financial-Analytics
│
├── Dataset/
│   ├── credit_card.csv
│   └── customer.csv
│
├── Python/
│   └── Credit_Card_Analytics.ipynb
│
├── SQL/
│   ├── create_tables.sql
│   ├── import_data.sql
│   └── credit_card_financial_queries.sql
│
├── PowerBI/
│   └── Credit_Card_Financial_Analytics_Dashboard.pbix
│
├── Report/
│   └── Credit_Card_Financial_Analytics_Project_Report.pdf
│
├── images/
│   └── dashboard.png
│
└── README.md
```

---

## Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- SQL Database Management
- Data Visualization
- Dashboard Development
- DAX Calculations
- Business Intelligence
- Data Storytelling

---

## Future Enhancements

- Integrate a live SQL database with Power BI
- Automate data refresh
- Add predictive analytics using Machine Learning
- Publish the dashboard to Power BI Service

---

## Author

**Eshrath Aziz**

- LinkedIn: https://www.linkedin.com/in/eshrath-aziz/
- GitHub: https://github.com/eshrathaziz

---

If you found this project useful, consider giving the repository a ⭐.
