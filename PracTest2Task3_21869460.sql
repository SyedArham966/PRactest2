/*task 3 q1*/

CREATE TABLE Branch( brNo INT PRIMARY KEY, brName VARCHAR(30));
 
 CREATE TABLE Employee( empNO INT PRIMARY KEY, checkDigit CHAR(1) NOT NULL, l    astName VARCHAR(25), brNo INT, CONSTRAINT fk_branch FOREIGN KEY(brNo) REFERE    NCES Branch(brNo));

/*task 3 q3*/
INSERT INTO Branch VALUES(4444,'zinnia');
INSERT INTO Employee VALUES(12345,'D','usman',4444,'waiz');

