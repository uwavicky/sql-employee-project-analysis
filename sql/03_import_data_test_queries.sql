/*Importing CSV files using pgAdmin

For each table, i did the following steps:

1. Right-click the table.
2. Select Import/Export Data.
3. Select Import.
4. Select the CSV file.
5. Set Format to csv.
6. Turn on Header.
7. Click Import.

The import was done in this order:

1. departments_large.csv
2. employees_large.csv
3. project_large.csv */

-- Test the departments table data
-- For the large dataset SELECT (*) is not recommended.
SELECT * FROM departments;

-- Check the number of records
SELECT COUNT(*) FROM departments;

-- Test the employees table by selecting 10 first records
SELECT * FROM employees 
LIMIT 10;

-- Check the number of records of employees table
SELECT COUNT(*) FROM employees;

-- Test the projects table by selecting 10 first records
SELECT * FROM projects 
LIMIT 10;

-- Check the number of records of projects table
SELECT COUNT(*) FROM projects;




