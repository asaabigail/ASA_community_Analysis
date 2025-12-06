/**************************************************************
Name: Alfred Somina Abigail
Course: IT143 – Week 5.2
Community: MyFC
File: EC_IT143_W5.2_MyFC_AA.sql
Description: Answers to 4 analysis questions for the MyFC dataset
**************************************************************/

---------------------------------------------------------------
-- Question 1 (Created by: Abigail Somina Alfred)
-- What is the total number of players in the MyFC player table?
---------------------------------------------------------------
SELECT COUNT(*) AS TotalPlayers
FROM dbo.tblPlayerDim;
---------------------------------------------------------------
-- Question 2 (Created by:Abigail Somina Alfred)
-- Which players have a salary greater than 200,000?
---------------------------------------------------------------
SELECT p.pl_name, s.salary_amount
FROM dbo.tblPlayerDim AS p
JOIN dbo.tblSalaryFact AS s
    ON p.pl_id = s.pl_id
WHERE s.salary_amount > 200000;
---------------------------------------------------------------
-- Question 3 (Created by:Abigail Somina Alfred)
-- What is the average salary of players on each team?
---------------------------------------------------------------
SELECT t.team_name,
       AVG(s.salary_amount) AS AvgSalary
FROM dbo.tblSalaryFact AS s
JOIN dbo.tblPlayerDim AS p
    ON s.pl_id = p.pl_id
JOIN dbo.tblTeamDim AS t
    ON p.t_id = t.t_id
GROUP BY t.team_name;
---------------------------------------------------------------
-- Question 4 (Created by:Abigail Somina Alfred)
-- List all players and show the team they play for.
---------------------------------------------------------------
SELECT p.pl_name,
       t.team_name
FROM dbo.tblPlayerDim AS p
JOIN dbo.tblTeamDim AS t
    ON p.t_id = t.t_id;