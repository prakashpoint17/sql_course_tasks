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


-- Q7. What percentage of patients are female?

-- Q8. Which city contributes the highest number of patients?

-- Q9. Which city contributes the lowest number of patients?

-- Q10. What is the average patient age by city?

-- Section B: Disease Analytics KPIs

-- Q11. Which disease has the highest number of patients?

-- Q12. Which disease has the lowest number of patients?

-- Q13. How many patients are diagnosed with Heart Disease?

-- Q14. How many patients are diagnosed with Diabetes?

-- Q15. What percentage of patients have Hypertension?

-- Q16. What is the average age of patients by disease?

-- Q17. Which disease affects the oldest patients on average?

-- Q18. Which disease affects the youngest patients on average?

-- Q19. What is the disease distribution across cities?

-- Q20. Which city has the highest number of Heart Disease patients?

-- Section C: Financial KPIs

-- Q21. What is the total treatment revenue generated?

-- Q22. What is the average treatment cost?

-- Q23. What is the maximum treatment cost?

-- Q24. What is the minimum treatment cost?

-- Q25. Which disease generates the highest revenue?

-- Q26. Which disease generates the lowest revenue?

-- Q27. What is the average treatment cost by disease?

-- Q28. Which patient incurred the highest treatment cost?

-- Q29. Which city generates the highest treatment revenue?

-- Q30. How many patients have treatment costs above the average cost?

-- Section D: Hospital Stay KPIs

-- Q31. What is the average hospital stay duration?

-- Q32. What is the maximum hospital stay duration?

-- Q33. What is the minimum hospital stay duration?

-- Q34. Which patient stayed the longest?

-- Q35. Which disease has the longest average stay?

-- Q36. Which disease has the shortest average stay?

-- Q37. What is the average stay duration by city?

-- Q38. How many patients stayed more than 10 days?

-- Q39. How many patients stayed less than 5 days?

-- Q40. What percentage of patients stayed more than the average duration?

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

