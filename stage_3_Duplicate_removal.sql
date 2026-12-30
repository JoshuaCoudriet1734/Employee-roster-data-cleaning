-- Project: Employee Roster Data Cleaning
-- Author: Josh Coudriet
-- Stage 3: Duplicate Removal
-- Purpose: Eliminate redundant employee records
-- to improve headcount and salary reporting.

USE employee_data_cleaning;

-- Table showing redundant records for stakeholders

SELECT count(*), count(DISTINCT employee_id), 
	count(*) - count(DISTINCT employee_id) AS Redundant_records
FROM employee_roster_staging;

-- showing 5 redundant employee ids
SELECT *
FROM employee_roster_staging
WHERE employee_id IN(
	SELECT employee_id
    FROM employee_roster_staging
    GROUP BY employee_id
    HAVING count(*) > 1
)
ORDER BY employee_id;

-- cleaning table made and duplicate employee ids have been removed
-- leaving 60 records
CREATE TABLE emplyee_roster_clean
like employee_roster_staging;

rename table emplyee_roster_clean TO employee_roster_clean;

insert into employee_roster_clean 
SELECT DISTINCT *
FROM employee_roster_staging;

Select * 
FROM employee_roster_clean;

-- validate all 3 tables for stakeholders 
select 
	(select count(*) FROM employee_roster_raw) AS raw_count,
    (SELECT count(*) FROM employee_roster_staging) AS staging_count,
    (SELECT count(*) FROM employee_roster_clean) AS cleaned_count;

SELECT employee_id, COUNT(*) as record_count
FROM employee_roster_clean
group by employee_id
HAVING count(*) > 1;




