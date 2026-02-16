
mysql> SELECT * FROM STU;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| APARNA  |   15 |     9 |         350 |        6 |
| BHAVANA |   15 |     9 |         450 |        6 |
| CHERRY  |   16 |     9 |         433 |        6 |
| DHANA   |   15 |     9 |         260 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| TEJU    |   16 |     9 |         594 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
+---------+------+-------+-------------+----------+

Insert a new student RAVI, age 16, class 9, total marks 520, subjects 6.
INSERT INTO STU(NAME,AGE,CLASS,TOTAL_MARKS,SUBJECTS)VALUES("RAVE",16,9,520,6);

Insert a student without giving TOTAL_MARKS (use NULL or default).
INSERT INTO STU(NAME,AGE,CLASS,TOTAL_MARKS,SUBJECTS)VALUES("RAVI",16,9,NULL,6);


Copy all students of Class 9 into another table STU_IN.
 CREATE TABLE STU_IN SELECT * FROM STU WHERE CLASS=9;
Query OK, 14 rows affected (0.16 sec)
Records: 14  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM STU_IN;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| APARNA  |   15 |     9 |         350 |        6 |
| BHAVANA |   15 |     9 |         450 |        6 |
| CHERRY  |   16 |     9 |         433 |        6 |
| DHANA   |   15 |     9 |         260 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| TEJU    |   16 |     9 |         594 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
| RAVI    |   16 |     9 |        NULL |        6 |
+---------+------+-------+-------------+----------+
14 rows in set (0.00 sec)

Display all students.
SELECT * FROM STU;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| APARNA  |   15 |     9 |         350 |        6 |
| BHAVANA |   15 |     9 |         450 |        6 |
| CHERRY  |   16 |     9 |         433 |        6 |
| DHANA   |   15 |     9 |         260 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| TEJU    |   16 |     9 |         594 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
| RAVI    |   16 |     9 |        NULL |        6 |
+---------+------+-------+-------------+----------+
Display only NAME and TOTAL_MARKS.
 SELECT NAME,TOTAL_MARKS FROM STU;
+---------+-------------+
| NAME    | TOTAL_MARKS |
+---------+-------------+
| APARNA  |         350 |
| BHAVANA |         450 |
| CHERRY  |         433 |
| DHANA   |         260 |
| JAYASRI |         470 |
| SESI    |         550 |
| BHUVANA |         590 |
| KEERTHI |         592 |
| TEJA    |         560 |
| TEJU    |         594 |
| ZERA    |         589 |
| MANASA  |         490 |
| RAVE    |         520 |
| RAVI    |        NULL |
+---------+-------------+
Show students whose AGE = 15.
 SELECT  * FROM STU WHERE AGE=15;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| APARNA  |   15 |     9 |         350 |        6 |
| BHAVANA |   15 |     9 |         450 |        6 |
| DHANA   |   15 |     9 |         260 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
+---------+------+-------+-------------+----------+
Find students studying in Class 9.
 SELECT  * FROM STU WHERE CLASS=9;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| APARNA  |   15 |     9 |         350 |        6 |
| BHAVANA |   15 |     9 |         450 |        6 |
| CHERRY  |   16 |     9 |         433 |        6 |
| DHANA   |   15 |     9 |         260 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| TEJU    |   16 |     9 |         594 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
| RAVI    |   16 |     9 |        NULL |        6 |
+---------+------+-------+-------------+----------+
14 rows in set (0.00 sec)
Find students who scored more than 500 marks.
 SELECT  * FROM STU WHERE TOTAL_MARKS>500;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| TEJU    |   16 |     9 |         594 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
+---------+------+-------+-------------+----------+

Display students whose marks are between 450 and 580.
 SELECT  * FROM STU WHERE TOTAL_MARKS BETWEEN 450 AND 580;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| BHAVANA |   15 |     9 |         450 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
+---------+------+-------+-------------+----------+

Find the top 3 highest scorers.
 SELECT TOTAL_MARKS FROM STU ORDER BY TOTAL_MARKS DESC LIMIT 3;
+-------------+
| TOTAL_MARKS |
+-------------+
|         594 |
|         592 |
|         590 |
+-------------+

Find the lowest scorer.
 SELECT * FROM STU ORDER BY TOTAL_MARKS LIMIT 1;
+------+------+-------+-------------+----------+
| NAME | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+------+------+-------+-------------+----------+
| RAVI |   16 |     9 |        NULL |        6 |
+------+------+-------+-------------+----------+

 SELECT * FROM STU  WHERE TOTAL_MARKS IS NOT NULL ORDER BY TOTAL_MARKS LIMIT 1;
+-------+------+-------+-------------+----------+
| NAME  | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+-------+------+-------+-------------+----------+
| DHANA |   15 |     9 |         260 |        6 |
+-------+------+-------+-------------+----------+

Count how many students are 15 years old.

mysql> SELECT COUNT(*) FROM STU WHERE AGE=15;
+----------+
| COUNT(*) |
+----------+
|        9 |
+----------+
Find the average marks of all students.
SELECT AVG(TOTAL_MARKS) FROM STU;
+------------------+
| AVG(TOTAL_MARKS) |
+------------------+
|         496.0000 |
+------------------+

Find students who scored more than average marks.
SELECT * FROM STU WHERE TOTAL_MARKS>(SELECT AVG(TOTAL_MARKS) FROM STU);
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| SESI    |   15 |     9 |         550 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| TEJU    |   16 |     9 |         594 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
+---------+------+-------+-------------+----------+

Display students whose name starts with 'A'.
 SELECT NAME FROM STU WHERE NAME LIKE 'A%';
+--------+
| NAME   |
+--------+
| APARNA |
+--------+

Display students whose name ends with 'A'.
 SELECT NAME FROM STU WHERE NAME LIKE '%A';
+---------+
| NAME    |
+---------+
| APARNA  |
| BHAVANA |
| DHANA   |
| BHUVANA |
| TEJA    |
| ZERA    |
| MANASA  |
+---------+

Find students whose name contains 'E'.
SELECT NAME FROM STU WHERE NAME LIKE '%E%';
+---------+
| NAME    |
+---------+
| CHERRY  |
| SESI    |
| KEERTHI |
| TEJA    |
| TEJU    |
| ZERA    |
| RAVE    |
+---------+

Show students in descending order of marks.
 SELECT * FROM STU ORDER BY TOTAL_MARKS DESC;
+---------+------+-------+-------------+----------+
| NAME    | AGE  | CLASS | TOTAL_MARKS | SUBJECTS |
+---------+------+-------+-------------+----------+
| TEJU    |   16 |     9 |         594 |        6 |
| KEERTHI |   15 |     9 |         592 |        6 |
| BHUVANA |   15 |     9 |         590 |        6 |
| ZERA    |   15 |     9 |         589 |        6 |
| TEJA    |   16 |     9 |         560 |        6 |
| SESI    |   15 |     9 |         550 |        6 |
| RAVE    |   16 |     9 |         520 |        6 |
| MANASA  |   15 |     9 |         490 |        6 |
| JAYASRI |   15 |     9 |         470 |        6 |
| BHAVANA |   15 |     9 |         450 |        6 |
| CHERRY  |   16 |     9 |         433 |        6 |
| APARNA  |   15 |     9 |         350 |        6 |
| DHANA   |   15 |     9 |         260 |        6 |
| RAVI    |   16 |     9 |        NULL |        6 |
+---------+------+-------+-------------+----------+