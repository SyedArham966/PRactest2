/* Waiz Usman
21869460
1/14/24*/

/* 
Task 1 
Q1 
*/

tee PracTest2_workings_21869460.out

/* task 1 q2*/

USE dswork
\. PracTest2Tables_1.sql
\. PracTest2Values_1.sql

/*task 1 q3*/

DESC Students;

/*task 1 q4*/

SELECT * FROM Students;

/* task 2 Q1 */


SELECT stuNo, phoneNo,courseCode FROM Students WHERE phoneNo IS NULL;
/*task 2 q2*/

SELECT stuNo, CONCAT(address1,', ', address2,', ', address3,', ', address4) AS StreetAddress FROM Students WHERE courseCode != 'CS5U' AND courseCode != 'EG5DU' AND courseCode != 'AG2PG' ;

/* Task 2 q3*/

SELECT stuNo,firstName, lastName,courseCode, DATE_FORMAT(birthDate, '%W, %e %M %Y') AS Birthday FROM Students WHERE courseCode LIKE 'CS%';

/* Task 2 q4*/

SELECT stuNo,firstName, startDate FROM Students WHERE DATEDIFF(SYSDATE(),startDate) <= 365.25*4;

/* Task 2 q5a*/

SELECT stuNo, firstName, lastName, ROUND(fieldDeposit) AS OldDeposit, ROUND(fieldDeposit*1.10) AS newDeposit FROM Students;
/* Task 2 q5b*/

SELECT stuNo, firstName, lastName, ROUND(fieldDeposit) AS OldDeposit, ROUND(fieldDeposit*1.10) AS newDeposit FROM Students WHERE ROUND(fieldDeposit*1.10) > 2000;

/*Task 3 q1*/


CREATE TABLE Branch( brNo INT PRIMARY KEY, brName VARCHAR(30));

CREATE TABLE Employee( empNO INT PRIMARY KEY, checkDigit CHAR(1) NOT NULL, lastName VARCHAR(25), brNo INT, CONSTRAINT fk_branch FOREIGN KEY(brNo) REFERENCES Branch(brNo));


