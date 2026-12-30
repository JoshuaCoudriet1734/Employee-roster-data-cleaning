-- Project: Employee Roster Data Cleaning
-- Author: Josh Coudriet
-- Stage 2: Staging Table Creation
-- Purpose: Preserve the original dataset and
-- establish a working environment for data cleaning.

USE employee_data_cleaning;

-- make staging table to fix issues
-- findings: table creation successful with 65 records shown

CREATE table employee_roster_staging
 like employee_roster_raw;
 
 insert into employee_roster_staging
 select *
 FROM employee_roster_raw;
 
 Select count(*)
 From employee_roster_staging;
 
 describe employee_roster_staging;
 
 Select * 
 From employee_roster_staging
 Limit 10;

 
 
