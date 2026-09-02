-- Food & HealtH NutritioN analytics 

use FoodHealthAnalytics;

-- Phase I — Beginner SQL Exercises (1–20) 

-- Part A — Basic SELECT and Filtering 
-- 1. Display all columns and all records from the Foods table. 
SELECT *
FROM Foods;

-- 2. Display only the FoodID, FoodName, CaloriesPer100g, ProteinPer100g, and FiberPer100g columns from the Foods table. 
SELECT 
    FoodID,
    FoodName,
    CaloriesPer100g,
    ProteinPer100g,
    FiberPer100g
FROM Foods;

-- 3. Display all food items that contain more than 10 grams of protein per 100 grams. 
SELECT *
FROM Foods
WHERE ProteinPer100g > 10;

-- 4. Display all food items that contain at least 5 grams of fiber per 100 grams. 
SELECT *
FROM Foods
WHERE FiberPer100g >= 5;

-- 5. Find all food items that contain less than 100 calories per 100 grams. 
SELECT *
FROM Foods
WHERE CaloriesPer100g < 100;
 
-- Part B — Sorting and Limiting Results 
-- 6. Display all food items in descending order of protein content, with the highest-protein food appearing first. 
SELECT *
FROM Foods
ORDER BY ProteinPer100g DESC;

-- 7. Display all food items in ascending order of calories per 100 grams, with the lowest- calorie food appearing first. 
SELECT *
FROM Foods
ORDER BY CaloriesPer100g;

-- 8. Display the 5 foods with the highest protein content. 
SELECT *
FROM Foods
ORDER BY ProteinPer100g DESC
LIMIT 5;

-- 9. Display the 10 foods with the highest fiber content. 
SELECT *
FROM Foods
ORDER BY FiberPer100g DESC
LIMIT 10;

-- 10. Display the 5 foods with the lowest calorie content. 
SELECT *
FROM Foods
ORDER BY CaloriesPer100g
LIMIT 5;
 
-- Part C — Searching and Filtering 
-- 11. Find all food items whose FoodName contains the word "Rice". 
SELECT *
FROM Foods
WHERE FoodName LIKE "%Rice%";

-- 12. Find all food items whose FoodName starts with the letter "C". 
SELECT *
FROM Foods
WHERE FoodName LIKE "C%";

-- 13. Find all food items belonging to a particular CategoryID. Use CategoryID = 3 for this exercise. 
SELECT *
FROM Foods
WHERE CategoryID = 3;

-- 14. Find all food items whose protein content is between 5 and 15 grams per 100 grams. 
SELECT *
FROM Foods
WHERE ProteinPer100g 
BETWEEN 5 AND 15;

-- 15. Find all food items that have both protein of at least 10 grams and fiber of at least 5 grams per 100 grams. 
SELECT *
FROM Foods
WHERE ProteinPer100g >= 10 AND FiberPer100g >= 5;


-- Part D — Aggregate Functions 
-- 16. Find the total number of food items available in the Foods table. 
SELECT COUNT(*) AS no_food_items
FROM Foods;

-- 17. Find the average calorie content of all food items. 
SELECT AVG(CaloriesPer100g) AS avg_calorie
FROM Foods;

-- 18. Find the highest protein content among all food items. 
SELECT MAX(ProteinPer100g) AS high_protine
FROM Foods;


SELECT *
FROM Foods
WHERE ProteinPer100g = 
    (SELECT MAX(ProteinPer100g) AS high_protine
    FROM Foods);

-- 19. Find the lowest fiber content among all food items. 
SELECT MIN(FiberPer100g) AS low_fiber
FROM Foods;

SELECT *
FROM Foods
WHERE FiberPer100g = 
    (SELECT MIN(FiberPer100g) AS low_fiber
    FROM Foods);

-- 20. — Final Phase I Challenge: 
-- Find the average calories, average protein, and average fiber of all food items. Display the 
-- results with meaningful column names such as AverageCalories, AverageProtein, and 
-- AverageFiber. 

SELECT 
    AVG(CaloriesPer100g) AS AverageCalories,
    AVG(ProteinPer100g) AS AverageProtein,
    AVG(FiberPer100g) AS AverageFiber
FROM Foods;

-- Phase II — Intermediate SQL Exercises (21–45) 

-- Part A — JOIN Operations 

-- 21. Display each food item together with its food category name. Display the FoodName and CategoryName. 
SELECT
    f.FoodID,
    f.FoodName,
    f.CategoryID,
    fc.CategoryName,
    fc.Description
FROM Foods AS f 
INNER JOIN Food_Categories AS fc 
    ON f.CategoryID = fc.CategoryID;

SELECT
    f.*,
    fc.CategoryName,
    fc.Description
FROM Foods AS f 
INNER JOIN Food_Categories AS fc 
    ON f.CategoryID = fc.CategoryID;

-- 22. Display the FoodName, CategoryName, CaloriesPer100g, ProteinPer100g, and FiberPer100g for every food item. 
SELECT 
    f.FoodName,
    fc.CategoryName,
    f.CaloriesPer100g,
    f.ProteinPer100g,
    f.FiberPer100g
FROM Foods AS f 
INNER JOIN Food_Categories AS fc 
    ON f.CategoryID = fc.CategoryID; 

-- 23. Find all foods containing more than 10 grams of protein per 100 grams. Display the FoodName, CategoryName, and ProteinPer100g. 
SELECT 
    f.FoodName,
    fc.CategoryName,
    f.ProteinPer100g
FROM Foods AS f 
INNER JOIN Food_Categories AS fc 
    ON f.CategoryID = fc.CategoryID
WHERE ProteinPer100g > 10;

-- 24. Display every food together with its nutrient name and nutrient amount per 100 grams. 
-- Display the FoodName, NutrientName, and AmountPer100g. 
SELECT
    f.FoodName,
    n.NutrientName,
    fn.AmountPer100g
FROM Foods AS f 
INNER JOIN Food_Nutrients As fn
    ON f.FoodID = fn.FoodID
INNER JOIN Nutrients AS n 
    ON n.NutrientID = fn.NutrientID

-- 25. Find all foods that contain Iron. Display the FoodName, NutrientName, and amount of Iron per 100 grams. 
SELECT 
    f.FoodName,
    n.NutrientName,
    fn.AmountPer100g
FROM Foods AS f 
INNER JOIN Food_Nutrients As fn
    ON f.FoodID = fn.FoodID
INNER JOIN Nutrients AS n 
    ON n.NutrientID = fn.NutrientID
WHERE n.NutrientName = "Iron";

-- Part B — Foods and Health Conditions 
-- 26. Display all food items associated with health conditions. Display the FoodName, ConditionName, SuitabilityScore, and EvidenceLevel. 
SELECT 
    f.FoodID,
    f.FoodName,
    hc.ConditionName,
    fhb.SuitabilityScore,
    fhb.EvidenceLevel
FROM Foods AS f 
INNER JOIN Food_Health_Benefits AS fhb 
    ON f.FoodID = fhb.FoodID
INNER JOIN Health_Conditions AS hc 
    ON hc.ConditionID = fhb.ConditionID;

-- 27. Find all foods associated with Type 2 Diabetes. Display the FoodName, Dietary Goal, SuitabilityScore, and EvidenceLevel. 
SELECT 
    f.FoodID,
    f.FoodName,
    hc.ConditionName,
    dg.GoalName,
    dg.Description,
    fhb.SuitabilityScore,
    fhb.EvidenceLevel
FROM Foods AS f 
INNER JOIN Food_Health_Benefits AS fhb
    ON f.FoodID = fhb.FoodID
INNER JOIN Dietary_Goals AS dg
    ON dg.GoalID = fhb.GoalID
INNER JOIN Health_Conditions AS hc
    ON hc.ConditionID = fhb.ConditionID
WHERE hc.ConditionName = "Type 2 Diabetes";

-- 28. Find all foods associated with Bone Health. Display the FoodName, Dietary Goal, 
-- SuitabilityScore, and EvidenceLevel. 

SELECT 
    f.FoodID,
    f.FoodName,
    hc.ConditionName,
    dg.GoalName,
    dg.Description,
    fhb.SuitabilityScore,
    fhb.EvidenceLevel
FROM Foods AS f 
INNER JOIN Food_Health_Benefits AS fhb
    ON f.FoodID = fhb.FoodID
INNER JOIN Dietary_Goals AS dg
    ON dg.GoalID = fhb.GoalID
INNER JOIN Health_Conditions AS hc
    ON hc.ConditionID = fhb.ConditionID
WHERE hc.ConditionName = "Bone Health";    

-- 29. Find all food-health-condition combinations having a SuitabilityScore of at least 85. 
-- Display the FoodName, ConditionName, SuitabilityScore, and EvidenceLevel. 
SELECT 
    f.FoodID,
    f.FoodName,
    hc.ConditionName,
    dg.GoalName,
    dg.Description,
    fhb.SuitabilityScore,
    fhb.EvidenceLevel
FROM Foods AS f 
INNER JOIN Food_Health_Benefits AS fhb
    ON f.FoodID = fhb.FoodID
INNER JOIN Dietary_Goals AS dg
    ON dg.GoalID = fhb.GoalID
INNER JOIN Health_Conditions AS hc
    ON hc.ConditionID = fhb.ConditionID
WHERE fhb.SuitabilityScore >= 85; 

-- 30. Find all foods associated with the dietary goal "Increase Dietary Fiber". Display the 
-- FoodName, GoalName, and SuitabilityScore. 
SELECT 
    f.FoodName,
    dg.GoalName,
    fhb.SuitabilityScore
FROM Foods AS f 
INNER JOIN Food_Health_Benefits AS fhb
    ON f.FoodID = fhb.FoodID
INNER JOIN Dietary_Goals AS dg
    ON dg.GoalID = fhb.GoalID
WHERE dg.GoalName = "Increase Dietary Fiber";

 
-- Part C — GROUP BY and HAVING 
-- 31. For each health condition, calculate the number of different food items associated with 
-- it. Display the ConditionName and FoodCount. 


-- 32. Find health conditions that have at least 5 different food items associated with them. 
-- Display the ConditionName and FoodCount. 
-- 33. For each health condition, calculate the average SuitabilityScore of its associated 
-- foods. Display the ConditionName and AverageSuitabilityScore. 
-- 34. Find health conditions whose average SuitabilityScore is greater than 80. Display the 
-- ConditionName and AverageSuitabilityScore. 
-- 35. For each dietary goal, calculate the number of different food items associated with 
-- that goal. Display the GoalName and FoodCount. 
 
-- Part D — CASE Expressions 
-- 36. Classify each food according to its protein content per 100 grams: 
--  15 grams or more → Very High Protein  
--  10–14.99 grams → High Protein  
--  5–9.99 grams → Moderate Protein  
--  Below 5 grams → Low Protein  
-- Display the FoodName, ProteinPer100g, and ProteinCategory. 
-- 37. Classify each food according to its fiber content per 100 grams: 
--  8 grams or more → Very High Fiber  
--  5–7.99 grams → High Fiber  
--  3–4.99 grams → Moderate Fiber  
--  Below 3 grams → Low Fiber  
-- Display the FoodName, FiberPer100g, and FiberCategory. 
-- 38. Create a NutritionProfile for each food using these rules: 
--  Protein ≥ 10 and Fiber ≥ 5 → High Protein & Fiber  
--  Protein ≥ 10 → High Protein  
--  Fiber ≥ 5 → High Fiber  
--  Otherwise → Other  
-- Display the FoodName, ProteinPer100g, FiberPer100g, and NutritionProfile. 
 
-- Part E — Subqueries 
-- 39. Find all foods whose protein content is higher than the average protein content of all 
-- foods. Display the FoodName and ProteinPer100g. 
-- 40. Find all foods whose fiber content is higher than the average fiber content of all foods. 
-- Display the FoodName and FiberPer100g. 
-- 41. Find all foods whose calorie content is higher than the average calorie content of all 
-- foods. Display the FoodName and CaloriesPer100g. 
 
-- Part F — Ranking and Window Functions 
-- 42. Rank all foods according to their protein content, with the food having the highest 
-- protein content receiving Rank 1. Display the FoodName, ProteinPer100g, and 
-- ProteinRank. 
-- 43. Display the RANK(), DENSE_RANK(), and ROW_NUMBER() for every food based on 
-- ProteinPer100g. Display the FoodName, ProteinPer100g, ProteinRank, ProteinDenseRank, 
-- and ProteinRowNumber. 
-- 44. Rank foods separately within each food category according to their protein content. 
-- Display the FoodName, CategoryName, ProteinPer100g, and CategoryProteinRank. 
-- 45. — Final Phase II Challenge: For every food category, find the top 3 foods with the 
-- highest protein content. Display the CategoryName, FoodName, ProteinPer100g, and 
-- ProteinRank. 