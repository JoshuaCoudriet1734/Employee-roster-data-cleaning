-- Project: Employee Roster Data Cleaning
-- Author: Josh Coudriet
-- Stage 5: Final Validation and Stakeholder Reporting
-- Purpose: Verify data integrity, measure improvements,
-- and identify outstanding data quality concerns.


USE employee_data_cleaning;


-- record count comparison
-- Findings: 65 org records with 5 records removed leaving 60 records. 
SELECT
    (SELECT COUNT(*) FROM employee_roster_raw) AS original_records,
    (SELECT COUNT(*) FROM employee_roster_clean) AS cleaned_records,
    (SELECT COUNT(*) FROM employee_roster_raw) -
    (SELECT COUNT(*) FROM employee_roster_clean) AS records_removed;
    
-- verify employee IDs
-- 60 total employees and 60 unique employees
-- 
SELECT COUNT(*) AS total_employees,
		COUNT( DISTINCT employee_id) AS unique_employees
FROM employee_roster_clean;

-- missing data summary
-- 0 records returned
SELECT *
FROM employee_roster_clean
WHERE employee_id IS NULL
    OR TRIM(employee_id) = '';
    
-- verify standardized values and data types
-- 20 employee count in each store
-- 3 employees currently have the NULL for departments and will
-- require HR for follow up.
-- 11 employees are inactive with 49 as active
-- Salary changed to decimal(10,2)

SELECT MIN(store) AS store,
       COUNT(*) AS employee_count
FROM employee_roster_clean
GROUP BY BINARY store;

SELECT MIN(department) AS department,
       COUNT(*) AS employee_count
FROM employee_roster_clean
GROUP BY BINARY department;

SELECT MIN(employment_status) AS employment_status,
       COUNT(*) AS employee_count
FROM employee_roster_clean
GROUP BY BINARY employment_status;

DESCRIBE employee_roster_clean;