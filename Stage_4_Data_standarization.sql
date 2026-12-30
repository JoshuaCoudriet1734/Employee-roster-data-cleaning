-- Project: Employee Roster Data Cleaning
-- Author: Josh Coudriet
-- Stage 4: Data Standardization
-- Purpose: Improve data consistency and reporting accuracy.

USE employee_data_cleaning;

describe employee_roster_clean;

-- Changing the data type for the salary
-- verified that 5 that contain either a $ or a ','. 

SELECT salary,
	Replace(REPLACE(salary, ',', ''), '$','')  AS cleaned_salary
FROM employee_roster_clean
	WHERE salary LIKE '%,%'
		OR salary LIKE '%$%';
        
-- removing commas and $     
SET SQL_SAFE_UPDATES = 0;
START TRANSACTION;

UPDATE employee_roster_clean
	SET salary = replace(replace(salary, ',', ''), '$', '') 
		WHERE salary LIKE '%,%'
			OR salary LIKE '%$%';
	SELECT row_count() AS corrected_records;
    COMMIT;
    
-- checking for blanks and null values    
-- changing blanks to null
-- successful
select employee_id, Salary
FROM employee_roster_clean
WHERE salary is null
or TRIM(salary) = '';

START TRANSACTION;
UPDATE employee_roster_clean
	SET salary = NULL
    WHERE TRIM(salary) = '';
    COMMIT;
    
    select employee_id, Salary
FROM employee_roster_clean
WHERE salary is null
or TRIM(salary) = '';

-- changing data type to decimal(10,2)
-- successfull

ALTER TABLE employee_roster_clean
MODIFY column salary DECIMAL(10,2) NULL;

DESCRIBE employee_roster_clean;
SELECT salary
FROM employee_roster_clean;

SET SQL_SAFE_UPDATES = 1;

-- ADD PRIMARY KEY
-- Successful
ALTER TABLE employee_roster_clean
add PRIMARY KEY (employee_id);
DESCRIBE employee_roster_clean;

-- whitespace issues
-- store = 1 , name = 2, department = 2, status = 1, phone = 1
-- whitespace issue resolved
SELECT 
	SUM(char_length(store) <> char_length(TRIM(store))) 
		AS store_issues,
	SUM(char_length(employee_id) <> char_length(TRIM(employee_id))) 
		AS employee_id_issues,
	SUM(char_length(employee_name) <> char_length(TRIM(employee_name))) 
		AS employee_name_issues,
	SUM(char_length(department) <> char_length(TRIM(department))) 
		AS department_issues,
	SUM(char_length(employment_status) <> char_length(TRIM(employment_status))) 
		AS employment_status_issues,
	SUM(char_length(email) <> char_length(TRIM(email))) 
		AS email_issues,
	SUM(char_length(phone_number) <> char_length(TRIM(phone_number))) 
		AS phone_number_issues,
	SUM(char_length(salary) <> char_length(TRIM(salary))) 
		AS salary_issues
FROM employee_roster_clean;

SET SQL_SAFE_updates = 0;

start transaction;

	update employee_roster_clean
		set store = trim(store),
        employee_name = trim(employee_name),
        Department = trim(department),
        employment_status = trim(employment_status),
        phone_number = trim(phone_number);
	Commit;
    set SQL_SAFE_UPDATES = 1;
    
    Select distinct store
    from employee_roster_clean;
      Select distinct department
    from employee_roster_clean;
      Select distinct employment_status
    from employee_roster_clean;
  
    
-- employment_status duplicates
-- Findings: multiple issues with capitalization, misspelling and unnecessary punctuation
-- Successful, there are now only 2 employment status, Active and Inactive

SELECT MIN(employment_status) AS employment_status,
       COUNT(*) AS employee_count
FROM employee_roster_clean
GROUP BY BINARY employment_status
ORDER BY employee_count DESC;

Select employee_id, 
		employment_status AS original_status,
			CASE 
				WHEN lower(employment_status) IN ('active', 'actve')
					THEN 'Active'
				WHEN Lower(employment_status) IN ('in-active', 'inactive')
					THEN 'Inactive'
				ELSE employment_status
			END AS Cleaned_status
From employee_roster_clean;

SET SQL_SAFE_UPDATES = 0;
start transaction;

UPDATE employee_roster_clean
	SET employment_status =
    CASE 
				WHEN lower(employment_status) IN ('active', 'actve')
					THEN 'Active'
				WHEN Lower(employment_status) IN ('in-active', 'inactive')
					THEN 'Inactive'
				ELSE employment_status
			END;
COMMIT;

SELECT MIN(employment_status) AS employment_status,
       COUNT(*) AS employee_count
FROM employee_roster_clean
GROUP BY BINARY employment_status
ORDER BY employee_count DESC;

SET SQL_SAFE_UPDATES = 1;

-- department 'SALES' needs fixed to 'Sales'
-- findings: successfully changed 'SALES' to 'Sales'

Select Distinct department
FROM employee_roster_clean;

SET SQL_SAFE_UPDATES = 0;

START TRANSACTION;

UPDATE employee_roster_clean
	SET department = 
		CASE
			WHEN department = 'SALES'
				THEN 'Sales'
			ELSE department
		END;
COMMIT;

-- Fix inconsistancies within store column
-- findings: store had 5 different variations and needs to be reduced to 3
-- successful, there is now only 3 stores. 

SELECT MIN(store) AS store,
       COUNT(*) AS employee_count
FROM employee_roster_clean
GROUP BY BINARY store;

Start transaction;

update employee_roster_clean
	SET store =
		CASE
			WHEN lower(store) = 'canton' THEN 'Canton'
            WHEN lower(store) = 'fairlawn' THEN 'Fairlawn'
            WHEN lower(store) = 'medina' THEN 'Medina'
		ELSE store
        END;
	COMMIT;
    
SELECT MIN(store) as store,
		count(*) As employee_count
From employee_roster_clean
GROUP BY BINARY store;

-- Email validation
-- Findings:
-- 3 missing email addresses identified.
-- Blank email addresses converted to NULL.
-- No capitalization inconsistencies identified.
-- No issues identified using basic email pattern validation.
-- Missing email addresses require HR follow-up.




SELECT employee_id,
       email AS original_email,
       LOWER(email) AS cleaned_email
FROM employee_roster_clean
WHERE BINARY email <> BINARY LOWER(email);

SELECT employee_id, 
		email as original_email
FROM employee_roster_clean
WHERE email IS NULL
		OR trim(email) = '';
START TRANSACTION;
	UPDATE employee_roster_clean
		SET email = NULL
        WHERE trim(email) = '';
COMMIT;
SELECT employee_id, 
		email as original_email
FROM employee_roster_clean
WHERE email IS NULL
		OR trim(email) = '';
        
SELECT employee_id, email
FROM employee_roster_clean
WHERE email NOT LIKE '%_@_%._%'
    AND email IS NOT NULL;
   
-- Phone number standardization
-- Removed inconsistent formatting characters.
-- Verified populated phone numbers contain 10 digits.
-- Standardized formatting to XXX-XXX-XXXX.
-- Missing phone numbers require HR follow-up.

SELECT Employee_id, Phone_number,
		char_length(phone_number) AS phone_length
FROM employee_roster_clean
ORDER BY phone_length;

SELECT employee_id,
       phone_number AS original_phone,
       REGEXP_REPLACE(phone_number, '[^0-9]', '') AS cleaned_phone
FROM employee_roster_clean;

SELECT employee_id,
       phone_number,
       CHAR_LENGTH(
           REGEXP_REPLACE(phone_number, '[^0-9]', '')
       ) AS digit_count
FROM employee_roster_clean
WHERE phone_number IS NOT NULL
    AND TRIM(phone_number) <> ''
    AND CHAR_LENGTH(
        REGEXP_REPLACE(phone_number, '[^0-9]', '')
    ) <> 10;
    
    
SET SQL_SAFE_UPDATES = 0;
Start TRANSACTION;

UPDATE employee_roster_clean
SET phone_number = REGEXP_REPLACE(phone_number, '[^0-9]', '')
WHERE phone_number IS NOT NULL
    AND TRIM(phone_number) <> '';

COMMIT;
SELECT employee_id, phone_number
FROM employee_roster_clean;

SELECT employee_id,
       phone_number AS original_phone,
       CONCAT(
           LEFT(phone_number, 3),
           '-',
           SUBSTRING(phone_number, 4, 3),
           '-',
           RIGHT(phone_number, 4)
       ) AS cleaned_phone
FROM employee_roster_clean
WHERE CHAR_LENGTH(phone_number) = 10;

UPDATE employee_roster_clean
SET phone_number = 
       CONCAT(
           LEFT(phone_number, 3),
           '-',
           SUBSTRING(phone_number, 4, 3),
           '-',
           RIGHT(phone_number, 4)
       )
WHERE CHAR_LENGTH(phone_number) = 10;
COMMIT;
SELECT employee_id, phone_number
FROM employee_roster_clean
WHERE phone_number NOT REGEXP '^[0-9]{3}-[0-9]{3}-[0-9]{4}$'
    AND phone_number IS NOT NULL
    AND TRIM(phone_number) <> '';

