USE student_performance;

SELECT *FROM performance_of_stuednts; 

-- Student Performance KPIs
-- Overall Average Score 
SELECT 
ROUND(AVG((`math score` + `science score` + `english score`)/3),2) 
AS overall_avg_score
FROM performance_of_stuednts;

-- Performance KPIs
-- Highest Scoring Student
SELECT *,
(`math score` + `science score` + `english score`) AS total_score
FROM performance_of_stuednts
ORDER BY total_score DESC
LIMIT 1;

-- Subject-wise Average Scores
SELECT ROUND(AVG(`math score`),2), ROUND(AVG(`science score`),2), ROUND(AVG(`english score`),2)
FROM performance_of_stuednts;

-- Pass Percentage
SELECT ROUND(
COUNT(
CASE WHEN `math score` >= 40 
AND `science score` >= 40
AND`english score` >= 40
 THEN 1 END) * 100.0 / COUNT(*), 2) AS Pass_Percentage
 FROM performance_of_stuednts;

-- Top Performing Gender
SELECT gender,
ROUND(AVG((`math score` + `science score` + `english score`)/3), 2) AS Avg_Score
FROM performance_of_stuednts
GROUP BY gender
ORDER BY Avg_Score DESC;

-- Best Performing Race/Group
SELECT `race/group`,
ROUND(AVG((`math score` + `science score` + `english score`)/3), 2) AS Avg_Score
FROM performance_of_stuednts
GROUP BY `race/group`
ORDER BY Avg_Score DESC ;

-- Impact of Test Preparation Course
SELECT `test prep course`,
ROUND(AVG((`math score` + `science score` + `english score`)/3), 2) AS Avg_Score
FROM performance_of_stuednts
GROUP BY `test prep course`;


-- Lifestyle & Education KPIs
-- Lunch Type vs Performance
SELECT lunch,
ROUND(AVG((`math score` + `science score` + `english score`)/3), 2) AS Avg_Score
FROM performance_of_stuednts
GROUP BY lunch;

-- Parent Education Impact
SELECT `parental education level`,
ROUND(AVG((`math score` + `science score` + `english score`)/3), 2) AS Avg_Score
FROM performance_of_stuednts
GROUP BY `parental education level`
ORDER BY Avg_Score DESC ;

-- Students Above Overall Average
SELECT COUNT(*) AS Student_Above_Avg
FROM performance_of_stuednts
WHERE (`math score` + `science score` + `english score`)/3 > (
SELECT AVG(`math score` + `science score` + `english score`)/3
FROM performance_of_stuednts );

-- Subject Topper
SELECT 'Math' AS subject, MAX(`math score`) AS highest_score
FROM performance_of_stuednts
UNION
SELECT 'Science', MAX(`science score`)
FROM performance_of_stuednts
UNION
SELECT 'English', MAX(`english score`)
FROM performance_of_stuednts;

-- Grade Distribution KPI
SELECT 
CASE
WHEN avg_score >= 90 THEN 'A+'
WHEN avg_score >= 75 THEN 'A'
WHEN avg_score >= 60 THEN 'B'
WHEN avg_score >= 40 THEN 'C'
ELSE 'Fail'
END AS grade,
COUNT(*) AS students
FROM
(
SELECT 
(`math score` + `science score` + `english score`)/3 AS avg_score
FROM performance_of_stuednts
) AS t
GROUP BY grade
ORDER BY students DESC;