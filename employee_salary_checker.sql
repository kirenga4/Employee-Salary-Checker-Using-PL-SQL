SET SERVEROUTPUT ON;
 DECLARE
   TYPE salaryArray IS VARRAY(3) OF NUMBER;
    TYPE employeeRec IS RECORD (
    emp_id NUMBER,
    emp_name VARCHAR(50),
    salaries salaryArray);
    emp employeeRec;
    total NUMBER :=0;
    avg_salary NUMBER :=0;
   BEGIN
   emp.emp_id := 100;
   emp.emp_name := 'Remy';
   emp.salaries := salaryArray(5000,1000,25000);
   FOR i IN 1..emp.salaries.COUNT LOOP
   total:= total+emp.salaries(i);
   END LOOP;
   avg_salary :=total/emp.salaries.COUNT;
   IF avg_salary < 15000 THEN
   GOTO low_salary;
   END IF;
   DBMS_OUTPUT.PUT_LINE('Employee ID:'||emp.emp_id);
   DBMS_OUTPUT.PUT_LINE('employee Name:'||emp.emp_name);
   DBMS_OUTPUT.PUT_LINE('MONTHLY SALARIES');
   FOR i IN 1..emp.salaries.COUNT LOOP
   DBMS_OUTPUT.PUT_LINE('month'||i||':'||emp.salaries(i));
   END LOOP;
    DBMS_OUTPUT.PUT_LINE('Average Salary: ' || avg_salary);
   GOTO end_program;
   <<low_salary>>
     DBMS_OUTPUT.PUT_LINE('Warning: Employee ' || emp.emp_name ||' has a low average salary (' || avg_salary || ').');
 
    
     <<end_program>>
   DBMS_OUTPUT.PUT_LINE('Program finished.');
   END;
   /