LAB 2: SQL Stored procedures and Cursor.
Submission by: 2025201017 Aryan


## Steps to Execute -->

1. Open MySQL Workbench and connect to your MySQL server.

2. Create a new schema for the lab using the following command:
  
   CREATE DATABASE lab2;
   USE lab2;

3. Create the desired tables using the commands given in the assignment.

4. Load each procedure using: 

SOURCE q1.sql;
SOURCE q2.sql;
SOURCE q3.sql;
SOURCE q4.sql;
SOURCE q5.sql;

5. Test each of the procedures using: 

CALL ListAllSubscribers();
CALL GetWatchHistoryBySubscriber(1);
CALL AddSubscriberIfNotExists('New User');
CALL SendWatchTimeReport();
CALL PrintEachSubscriberHistory();

NOTE: Since SQL workbench only lists the last result table I used a temporary table to store all results and show it all at once. Except in Q5 where you have to see all results individually.