# Employee-roster-data-cleaning
SQL based employee roster data cleaning and validation project focused on data standardization, duplicate removal, data integrity and workforce reporting.

# Employee Roster Data Cleaning

**Author:** Josh Coudriet  
**Tools:** MySQL, MySQL Workbench, SQL  
**Industry:** Human Resources and Retail Operations

## Project Overview

This project demonstrates a structured SQL data cleaning process using a synthetic employee roster containing inconsistent formatting, duplicate records, missing information and inappropriate data types.

The objective was to transform the raw dataset into a reliable source for workforce reporting and salary analysis.

## Project Results

| Metric | Result |
|---|---:|
| Original records | 65 |
| Cleaned records | 60 |
| Duplicate records removed | 5 |
| Redundant records eliminated | 7.69% |
| Missing department assignments identified | 3 |
| Missing email addresses identified | 3 |

## Cleaning Process

1. Exploratory data analysis
2. Staging table creation
3. Duplicate identification and removal
4. Data type correction
5. Primary key creation
6. Whitespace removal
7. Categorical value standardization
8. Email and phone number standardization
9. Missing value handling
10. Final data validation

## SQL Skills Demonstrated

- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- CASE WHEN statements
- String manipulation
- Regular expressions
- UPDATE statements
- ALTER TABLE
- Transactions
- Primary keys
- Data integrity validation

## Business Insights

The cleaned dataset supports workforce reporting, including:

- Employee headcount by store
- Active employee headcount by department
- Average annual salary by department
- Employee data completeness reporting

## Business Recommendations

Missing employee information should be reviewed by HR rather than estimated or fabricated. Employee records with incomplete information were retained to preserve accurate headcount reporting.

## Data Source

The dataset is synthetic and was created for educational and portfolio purposes. It does not represent actual employees or confidential company information.
