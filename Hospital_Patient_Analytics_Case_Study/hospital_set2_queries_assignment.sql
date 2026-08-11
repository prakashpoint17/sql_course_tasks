use hospital_db;

SELECT * 
FROM PatientRecords;

-- Hospital Patient Analytics – 50 KPI Questions
-- Section A: Patient Demographics KPIs

-- Q1. How many patients are registered in the hospital?
SELECT COUNT(*)
FROM PatientRecords;

-- Q2. What is the average age of patients?
SELECT AVG(Age)
FROM PatientRecords;

-- Q3. Who is the youngest patient?
SELECT *
FROM PatientRecords
WHERE Age = 
(
SELECT MIN(Age) 
FROM PatientRecords
);

-- Q4. Who is the oldest patient?
SELECT *
FROM PatientRecords
WHERE Age = 
(
SELECT MAX(Age) 
FROM PatientRecords
);

-- Q5. How many male and female patients are there?
SELECT Gender,COUNT(*)
FROM PatientRecords
GROUP BY Gender;

-- Q6. What percentage of patients are male?
-- SELECT Gender,
-- 	COUNT(*),
--     (COUNT(*)/(
-- 		SELECT COUNT(*) 
--         FROM PatientRecords)) * 100 
--         AS percentage
-- FROM PatientRecords
-- GROUP BY Gender;

SELECT ((
	SELECT COUNT(*) AS m_count
	FROM PatientRecords
	GROUP BY Gender
	HAVING Gender = "Male"
) / COUNT(*)) * 100 AS m_percentage
FROM PatientRecords;

-- Q7. What percentage of patients are female?
SELECT ((
	SELECT COUNT(*) AS m_count
	FROM PatientRecords
	GROUP BY Gender
	HAVING Gender = "Female"
) / COUNT(*)) * 100 AS m_percentage
FROM PatientRecords;

-- Q8. Which city contributes the highest number of patients?
SELECT City,(COUNT(*)) AS p_count
FROM PatientRecords
GROUP BY City
ORDER BY p_count DESC
LIMIT 1;

-- Q9. Which city contributes the lowest number of patients?
SELECT City,(COUNT(*)) AS p_count
FROM PatientRecords
GROUP BY City
ORDER BY p_count
LIMIT 1;

-- Q10. What is the average patient age by city?
SELECT City,(AVG(Age)) AS avg_age
FROM PatientRecords
GROUP BY City;

-- Section B: Disease Analytics KPIs

-- Q11. Which disease has the highest number of patients?
SELECT Disease,COUNT(*) AS p_count
FROM PatientRecords
GROUP BY Disease
ORDER BY p_count DESC
LIMIT 1;

-- Q12. Which disease has the lowest number of patients?
SELECT Disease,COUNT(*) AS p_count
FROM PatientRecords
GROUP BY Disease
ORDER BY p_count
LIMIT 1;

-- Q13. How many patients are diagnosed with Heart Disease?
SELECT Disease,COUNT(*) AS p_count
FROM PatientRecords
GROUP BY Disease
HAVING Disease LIKE "Heart Disease";

-- Q14. How many patients are diagnosed with Diabetes?
SELECT Disease,COUNT(*) AS p_count
FROM PatientRecords
GROUP BY Disease
HAVING Disease LIKE "Diabetes";

-- Q15. What percentage of patients have Hypertension?
SELECT 
	((SELECT
	COUNT(*) AS p_count
		FROM PatientRecords
		GROUP BY Disease
		HAVING Disease 
		LIKE "Hypertension") 
	/ COUNT(*)) * 100 AS percentage
    FROM PatientRecords;

-- Q16. What is the average age of patients by disease?
SELECT Disease,(AVG(Age)) AS avg_age
FROM PatientRecords
GROUP BY Disease;

-- Q17. Which disease affects the oldest patients on average?
SELECT Disease,AVG(Age) As avg_age
FROM PatientRecords
GROUP BY Disease
ORDER BY avg_age DESC
LIMIT 1;

-- Q18. Which disease affects the youngest patients on average?
SELECT Disease,AVG(Age) As avg_age
FROM PatientRecords
GROUP BY Disease
ORDER BY avg_age
LIMIT 1;

-- Q19. What is the disease distribution across cities?
SELECT City,Disease,COUNT(*)  AS d_dist
FROM PatientRecords
GROUP BY City,Disease;

-- Q20. Which city has the highest number of Heart Disease patients?
SELECT City,Disease,COUNT(*)  AS d_dist
FROM PatientRecords
GROUP BY City,Disease
HAVING Disease LIKE "Heart Disease"
ORDER BY d_dist DESC
LIMIT 1;

-- Section C: Financial KPIs

-- Q21. What is the total treatment revenue generated?
SELECT SUM(TreatmentCost)
FROM PatientRecords;

-- Q22. What is the average treatment cost?
SELECT AVG(TreatmentCost)
FROM PatientRecords;

-- Q23. What is the maximum treatment cost?
SELECT MAX(TreatmentCost)
FROM PatientRecords;

-- Q24. What is the minimum treatment cost?
SELECT MIN(TreatmentCost)
FROM PatientRecords;

-- Q25. Which disease generates the highest revenue?
SELECT Disease,SUM(TreatmentCost) as revenue
FROM PatientRecords
GROUP BY Disease
ORDER BY revenue DESC 
LIMIT 1;

-- Q26. Which disease generates the lowest revenue?
SELECT Disease,SUM(TreatmentCost) as revenue
FROM PatientRecords
GROUP BY Disease
ORDER BY revenue 
LIMIT 1;

-- Q27. What is the average treatment cost by disease?
SELECT Disease,AVG(TreatmentCost) as Avg_revenue
FROM PatientRecords
GROUP BY Disease;

-- Q28. Which patient incurred the highest treatment cost?
SELECT * 
FROM PatientRecords
WHERE TreatmentCost = (SELECT 
MAX(TreatmentCost) 
FROM PatientRecords);


-- Q29. Which city generates the highest treatment revenue?
SELECT City,SUM(TreatmentCost) as city_revenue
FROM PatientRecords
GROUP BY City
ORDER BY city_revenue DESC 
LIMIT 1;

-- Q30. How many patients have treatment costs above the average cost?
SELECT COUNT(*) AS above_avg_cost
FROM PatientRecords
WHERE TreatmentCost > (SELECT
	AVG(TreatmentCost)
	FROM PatientRecords);

-- Section D: Hospital Stay KPIs

-- Q31. What is the average hospital stay duration?
WITH stay_duration As
(SELECT DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT AVG(stay_difference) As avg_stay
FROM stay_duration;

-- Q32. What is the maximum hospital stay duration?
WITH stay_duration As
(SELECT DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT MAX(stay_difference) As max_stay
FROM stay_duration;

-- Q33. What is the minimum hospital stay duration?
WITH stay_duration As
(SELECT DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT MIN(stay_difference) As min_stay
FROM stay_duration;

-- Q34. Which patient stayed the longest?
WITH stay_duration As
(
SELECT *,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT *
FROM stay_duration
WHERE stay_difference = (
	SELECT MAX(stay_difference)
	FROM stay_duration);

-- Q35. Which disease has the longest average stay?
WITH stay_duration As
(SELECT Disease,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT Disease,AVG(stay_difference) As avg_stay
FROM stay_duration
Group BY Disease
ORDER BY avg_stay DESC
LIMIT 1;

-- Q36. Which disease has the shortest average stay?
WITH stay_duration As
(SELECT Disease,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT Disease,AVG(stay_difference) As avg_stay
FROM stay_duration
Group BY Disease
ORDER BY avg_stay 
LIMIT 1;


-- Q37. What is the average stay duration by city?
WITH stay_duration As
(SELECT City,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords)
SELECT City,AVG(stay_difference) As avg_stay
FROM stay_duration
Group BY City;


-- Q38. How many patients stayed more than 10 days?

WITH stay_duration As
(SELECT *,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords
WHERE DATEDIFF(DischargeDate,AdmissionDate) > 10)
SELECT COUNT(*)
FROM stay_duration;

-- patients stayed more than 10 days?
WITH stay_duration As
(SELECT *,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords
WHERE DATEDIFF(DischargeDate,AdmissionDate) > 10)
SELECT *
FROM stay_duration;


-- Q39. How many patients stayed less than 5 days?
WITH stay_duration As
(SELECT *,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords
WHERE DATEDIFF(DischargeDate,AdmissionDate) < 5)
SELECT COUNT(*)
FROM stay_duration;

-- patients stayed less than 5 days?
WITH stay_duration As
(SELECT *,DATEDIFF(DischargeDate,AdmissionDate) AS stay_difference
FROM PatientRecords
WHERE DATEDIFF(DischargeDate,AdmissionDate) < 5)
SELECT *
FROM stay_duration;


-- Q40. What percentage of patients stayed more than the average duration?

WITH stay_duration AS
(
    SELECT *,
           DATEDIFF(DischargeDate, AdmissionDate) AS stay_difference
    FROM PatientRecords
)
SELECT
    COUNT(*) * 100.0 / (SELECT COUNT(*) FROM PatientRecords) AS percentage
FROM stay_duration
WHERE stay_difference >
(
    SELECT AVG(stay_difference)
    FROM stay_duration
);

-- Section E: Health Analytics KPIs

-- Q41. What is the average Blood Pressure of all patients?

-- Q42. What is the average Cholesterol level?

-- Q43. What is the average BMI?

-- Q44. How many patients have Blood Pressure above 140?

-- Q45. How many patients have Cholesterol above 240?

-- Q46. How many patients have BMI greater than 30?

-- Q47. Which disease has the highest average Blood Pressure?

-- Q48. Which disease has the highest average Cholesterol?

-- Q49. Which disease has the highest average BMI?

-- Q50. How many smokers and non-smokers are there?

