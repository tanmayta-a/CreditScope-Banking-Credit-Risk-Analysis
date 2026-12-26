# CreditScope | Banking Credit Risk & Loan Portfolio Analysis

**An End-to-End Data Analytics Project | Excel • Statistics • PostgreSQL • SQL • Power BI**

## Project Overview

CreditScope is an end-to-end banking analytics project designed to evaluate loan portfolio quality, identify high-risk borrower segments, analyze default patterns, and assess financial exposure.

The project follows a structured data analytics workflow, combining statistical techniques, database management, SQL-based investigation, and interactive Power BI dashboards to convert raw lending data into actionable business insights.

Rather than focusing only on visualization, this project emphasizes data quality, analytical reasoning, risk assessment, and business-oriented decision-making.

## Business Problem

Loan defaults create financial risks for lending institutions. Banks need to understand which borrower segments and loan categories are associated with higher default rates and where their loan portfolios face greater financial exposure.

**Key business questions addressed:**
- Which loan grades have the highest default rates?
- Which borrower income groups show greater credit risk?
- How does loan-to-income ratio relate to default patterns?
- Does previous default history indicate higher borrower risk?
- Which loan purposes and home ownership categories show higher default rates?
- Which loan grades contribute most to total defaults?
- How is defaulted loan principal distributed across loan grades?

## Tools & Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Data cleaning, preparation, statistical analysis |
| PostgreSQL | Database management, data storage and validation |
| SQL | Data extraction, transformation and analytical queries |
| Power BI | DAX measures, KPI development and interactive dashboards |
| Python | Data analysis, validation and visualization |
| Pandas & Matplotlib | Data manipulation, statistical analysis and visualization |

## Analytical Workflow

**1. Data Cleaning & Preparation – Excel**
- Inspected dataset structure and data quality.
- Identified and handled missing values.
- Detected and removed duplicate records.
- Performed range checks and consistency validation.
- Created meaningful analytical categories for borrower and loan attributes.
- Prepared the dataset for statistical and SQL analysis.

**2. Statistical Analysis & Data Quality Assessment**
- Applied descriptive statistical analysis to understand data distributions.
- Examined missing-value patterns and duplicate records.
- Performed outlier detection and range-based validation.
- Analyzed distributions of borrower income, age, employment length, loan amounts, and interest rates.
- Created risk segments to compare borrower and loan characteristics.
- Evaluated default-rate differences across analytical categories.

**3. Database Management – PostgreSQL**
- Imported the prepared dataset into PostgreSQL.
- Organized and validated the data.
- Performed record-count and data-quality checks.
- Prepared structured data for further analysis.

**4. SQL-Based Business Analysis**
- Analyzed default rates across loan grades and borrower segments.
- Evaluated default contribution by loan grade.
- Investigated high-risk borrower and loan-purpose combinations.
- Compared loan amounts and interest rates across risk categories.
- Analyzed defaulted loan principal and financial exposure.
- Used SQL queries to extract business-focused findings.

**5. Dashboard Development – Power BI**
- Developed DAX measures for portfolio KPIs.
- Created interactive visualizations and analytical comparisons.
- Designed a three-page dashboard for portfolio, borrower, and financial exposure analysis.
- Presented findings through business insights and risk indicators.

**6. Python-Based Analysis & Validation**
- Used Python and Pandas for dataset inspection and validation.
- Analyzed missing values, duplicate records, descriptive statistics, and potential outliers.
- Recalculated overall default rates and validated SQL findings across loan grades.
- Analyzed default patterns across borrower income categories and loan purposes.
- Created three visualizations using Matplotlib to communicate credit risk patterns.
- Cross-validated Python results against the existing PostgreSQL analysis.

  Python Notebook: CreditScope Python Analysis

## Dataset Overview

| Metric | Value |
|---|---:|
| Total Loan Applications | 32,409 |
| Total Defaults | 7,088 |
| Non-Default Loans | 25,321 |
| Overall Default Rate | 21.87% |

## Key Business Insights

- **Loan Grade G:** Highest default rate of 98.44%, based on 64 applications.
- **Loan Grade D:** Largest contributor to total defaults, accounting for 30.15%.
- **Low-Income Borrowers:** Borrowers earning below 30K recorded a 47.20% default rate.
- **High Loan-to-Income Ratio:** This segment recorded a 38.19% default rate.
- **Previous Default History:** Borrowers with a previous default history showed a 37.86% default rate.
- **High-Interest Loans:** Loans with interest rates of 15% or above recorded a 57.98% default rate.

*Note: These findings represent observed associations in the dataset and do not establish causation.*

## Power BI Dashboard

The project includes three interactive analytical pages:

**Page 1 – Executive Overview**
- Overall loan portfolio KPIs.
- Default distribution across loan grades.
- Loan intent and home ownership analysis.
- Key portfolio-level business insights.
- 
![Executive Overview](Dashboard_Screenshots/Executive_Overview.png)

**Page 2 – Borrower Analysis**
- Default patterns across income categories.
- Employment-length-based risk analysis.
- Borrower segmentation and risk comparisons.

![Borrower Analysis](Dashboard_Screenshots/Borrower_Analysis.png)

**Page 3 – Financial Exposure**
- Total and defaulted loan amounts.
- Defaulted amount percentage.
- Loan-grade-wise financial exposure.
- Average loan amount and interest-rate comparisons.
  
![Financial Exposure](Dashboard_Screenshots/Financial_Exposure.png)

## Skills Demonstrated

- Data Cleaning & Data Quality Assessment
- Statistical Analysis & Outlier Detection
- Descriptive Statistics
- Data Segmentation & Risk Analysis
- PostgreSQL Database Management
- SQL Querying & Business Analysis
- Power BI & DAX
- KPI Development & Dashboard Design
- Business Insights & Data Storytelling

## Project Outcome

CreditScope demonstrates how raw lending data can be transformed into a structured analytical solution. It highlights portfolio-level risk patterns, identifies borrower segments associated with higher defaults, and evaluates financial exposure to support data-driven credit risk assessment.

## Disclaimer

This analysis is based on the available dataset. Observed relationships should not be interpreted as causal relationships. Defaulted loan amounts represent principal associated with default-marked loans and should not be treated as actual realized financial losses.
