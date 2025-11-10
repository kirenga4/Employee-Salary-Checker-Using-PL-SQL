## Muhirwa Kirenga Remy
 ## 28368


## Employee Salary Checker Using PL/SQL

1. **Problem Description**

The program manages employee salary data and demonstrates the use of Collections, Records, and GOTO statements in PL/SQL.

Stores monthly salaries of an employee using a **VARRAY collection.**

**Record** is used to hold:

Employee ID
Employee Name
Salaries (as a collection)

Calculates the average salary.

If the average salary is below  (e.g., 15000), jumps to a warning message using a **GOTO statement**.
Otherwise, prints the employee information and monthly salaries.

**Purpose:**

Learn and practice VARRAY collections, records, loops, and GOTO statements.

Input:

Employee ID (number)

Employee Name (string)

Monthly salaries for 3 months (numbers)

Output:

If average salary ≥ threshold → Employee details and monthly salaries.

If average salary < threshold → Warning about low salary.

## 2. Explanation of Solution

**Collections (VARRAY)**:

A VARRAY named salaryArray stores 3 monthly salaries.

Ordered and fixed size.

**.COUNT :**
is used to iterate over the collection in loops.

Records:

employeeRec stores employee ID, name, and salaries together.

Makes it easier to manage related data in a single variable.

**GOTO Statement:**

meaning the program immediately jumps when it executes GOTO

Example:

IF avg_salary < 15000 THEN
    GOTO low_salary;
END IF;

<<low_salary>>
DBMS_OUTPUT.PUT_LINE('Warning: Employee ' || emp.emp_name || ' has a low average')

**Expected Output**
Employee ID: 101
Employee Name: Alice
Monthly Salaries:
Month 1: 5000
Month 2: 15000
Month 3: 25000

**program finished**
