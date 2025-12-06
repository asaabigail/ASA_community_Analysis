/**************************************************************
Name: Alfred Somina Abigail
Course: IT143 – Week 5.2
Community: Simpsons
File: EC_IT143_W5.2_Simpsons_ASA.sql
Description: Answers to 4 analysis questions for the Simpsons dataset
**************************************************************/
---------------------------------------------------------------
-- Question 1 (Created by:Abigail somina Alfred )
-- How many total characters exist in the dataset?
---------------------------------------------------------------
SELECT COUNT(*) AS TotalCharacters
FROM dbo.tblCharacterDim;
---------------------------------------------------------------
-- Question 2 (Created by:Abigaill Somina Alfred)
-- Which characters appear in more than 50 episodes?
---------------------------------------------------------------
SELECT c.character_name,
       COUNT(a.episode_id) AS EpisodeCount
FROM dbo.tblAppearanceFact AS a
JOIN dbo.tblCharacterDim AS c
    ON a.character_id = c.character_id
GROUP BY c.character_name
HAVING COUNT(a.episode_id) > 50;
---------------------------------------------------------------
-- Question 3 (Created by:Abigail Somina Alfred)
-- What is the number of episodes released per season?
---------------------------------------------------------------
SELECT season_number,
       COUNT(*) AS TotalEpisodes
FROM dbo.tblEpisodeDim
GROUP BY season_number
ORDER BY season_number;
---------------------------------------------------------------
-- Question 4 (Created by:Abigail Somina Alfred)
-- Which episode titles contain the word "Homer"?
---------------------------------------------------------------
SELECT episode_title
FROM dbo.tblEpisodeDim
WHERE episode_title LIKE '%Homer%';