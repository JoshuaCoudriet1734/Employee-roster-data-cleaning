CREATE DATABASE Employee_data_cleaning;

USE employee_data_cleaning;

CREATE TABLE employee_rooster_raw(
	employee_id VARCHAR(20),
    employee_name VARCHAR(20),
    department VARCHAR(50),
    store VARCHAR(50),
    employment_status VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(30),
    salary varchar(30)
);
USE employee_data_cleaning;

-- verify table import 
-- successful 65 records returned

select *
from employee_rooster_raw
limit 10;

Select count(*) AS total_records
from employee_rooster_raw;
-- ======================================================
-- project: Employee Rooster Data Cleaning
-- author: Joshua Coudriet
-- stage 1: Exploratory Data Analysis
-- purpose: Identify data quality issues before cleaning
-- =======================================================
USE employee_data_cleaning;

-- findings: some whitespace issues in store column
-- salary has inconsistant commas and $ signs(check data type)
-- ask if employee name should have first and last name column
-- employement_status has whitespace
SELECT * 
FROM employee_rooster_raw
LIMIT 19;

-- salary as varchar
-- no primary key
DESCRIBE employee_rooster_raw;

-- 65 records in total
-- but only 60 employee_id records 
-- employee_id EMP-1044,1003,1029,1008,1012 all have more than 1 record count that
-- seem to be duplicates
SELECT count(*) AS total_records
FROM employee_rooster_raw;

SELECT count(distinct employee_id) AS total_records
FROM employee_rooster_raw;

SELECT employee_id,
count(*) AS record_count
FROM employee_rooster_raw
GROUP BY employee_id
HAVING count(*) > 1;

SELECT *
FROM employee_rooster_raw
WHERE employee_id IN(
	SELECT employee_id
    FROM employee_rooster_raw
    GROUP BY employee_id
    HAVING count(*) > 1
)
ORDER BY employee_id;

RENAME table employee_rooster_raw TO employee_roster_raw;



