CREATE DATABASE student_performance;
USE student_performance;

SELECT *FROM performance_of_stuednts;                                                                                                       

-- Total Record
SELECT COUNT(*) AS Total_Record FROM performance_of_stuednts;

-- Check NULL values
SELECT SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
SUM(CASE WHEN `race/group` IS NULL THEN 1 ELSE 0 END) AS Null_group,
SUM(CASE WHEN `parental education level` IS NULL THEN 1 ELSE 0 END) AS Null_parental_education_level,
SUM(CASE WHEN lunch IS NULL THEN 1 ELSE 0 END) AS Null_lunch,
SUM(CASE WHEN `test prep course` IS NULL THEN 1 ELSE 0 END) AS Null_test_prep_course,
SUM(CASE WHEN `math score` IS NULL THEN 1 ELSE 0 END) AS Null_math_score,
SUM(CASE WHEN `science score` IS NULL THEN 1 ELSE 0 END) AS Null_science_score,
SUM(CASE WHEN `english score` IS NULL THEN 1 ELSE 0 END) AS Null_english_score 
FROM performance_of_stuednts;

-- Check Duplicate values
SELECT COUNT(*) AS Duplicate_value FROM performance_of_stuednts
GROUP BY gender,
`race/group`,
`parental education level`,
lunch,
`test prep course`,
`math score`,`science score`,
`english score`
HAVING COUNT(*) >= 1;

-- Standardize Text Values
SET SQL_SAFE_UPDATES = 0;

UPDATE performance_of_stuednts
SET gender = LOWER(gender),
`race/group` = LOWER(`race/group`),
`parental education level` = LOWER(`parental education level`),
lunch = LOWER(lunch),
`test prep course` = LOWER(`test prep course`);

-- Remove Extra Spaces
UPDATE performance_of_stuednts
SET gender = TRIM(gender),
`race/group` = TRIM(`race/group`),
`parental education level` = TRIM(`parental education level`),
lunch = TRIM(lunch),
`test prep course` = TRIM(`test prep course`);

-- Check Unique values
SELECT DISTINCT(gender) FROM performance_of_stuednts;
SELECT DISTINCT(`parental education level`) FROM performance_of_stuednts;
SELECT DISTINCT(lunch) FROM performance_of_stuednts;
SELECT DISTINCT(`test prep course`) FROM performance_of_stuednts;


-- Check Invalid Number
SELECT * FROM performance_of_stuednts
WHERE `math score` < 0 OR `math score` > 100
OR `science score` < 0 OR `science score` > 100
OR `english score` < 0 OR `english score` > 100;

-- Replace Negative Values (if any)

UPDATE performance_of_stuednts
SET `math score` = CASE
		WHEN `math score` < 0 THEN NULL 
		ELSE `math score`
END,
 `science score` = CASE 
			WHEN `science score` < 0 THEN NULL
			ELSE `science score`
END,
 `english score` = CASE
			WHEN `english score` < 0 THEN NULL
            ELSE `english score`
END;

-- Check Outliers
SELECT * FROM performance_of_stuednts
WHERE `math score` > 100 
OR `science score` > 100
OR `english score` > 100; 

-- Add Total Score Column
ALTER TABLE performance_of_stuednts
ADD COLUMN `total score` INT;

-- Update Total Score

UPDATE performance_of_stuednts
SET `total score` = `math score` + `science score` + `english score`;

SELECT *FROM performance_of_stuednts;

-- Add Average Score Column
ALTER TABLE performance_of_stuednts
ADD COLUMN `avg score` INT;

-- Modify Column Data Type
ALTER TABLE performance_of_stuednts
MODIFY COLUMN `avg score` DECIMAL(5,2);

-- Update Average Score Column
UPDATE performance_of_stuednts
SET `avg score` = (`math score` + `science score` + `english score`)/3;	

SELECT *FROM performance_of_stuednts LIMIT 10;