-- CREATE DATABASE smarthealth_db;


-- -- Step 2.2: Tell MySQL to USE this database
-- -- From now on, all tables we create go inside smarthealth_db
-- USE smarthealth_db;
-- Step 3.1: Create the main patients table
-- Each column stores one type of health measurement
-- CREATE TABLE patients (
--     patient_id      INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each patient
--     pregnancies     INT,                              -- Number of times pregnant
--     glucose         FLOAT,                           -- Blood sugar level (most important!)
--     blood_pressure  FLOAT,                           -- Diastolic blood pressure mm Hg
--     skin_thickness  FLOAT,                           -- Triceps skin fold thickness mm
--     insulin         FLOAT,                           -- 2-Hour serum insulin mu U/ml
--     bmi             FLOAT,                           -- Body Mass Index (weight/height²)
--     diabetes_pedigree FLOAT,                         -- Genetic diabetes risk score
--     age             INT,                             -- Age in years
--     outcome         INT                              -- 1 = Has diabetes, 0 = No diabetes
-- );


-- SELECT COUNT(*) FROM patients;
-- Always start by looking at your data
-- LIMIT 10 means show only first 10 rows (prevents overwhelming output)
-- SELECT * FROM patients LIMIT 10;

-- outcome = 1 means diabetic, outcome = 0 means healthy
-- This shows the class distribution of our dataset
-- SELECT 
--     outcome,
--     COUNT(*) AS patient_count,
--     ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM patients), 2) AS percentage
-- FROM patients
-- GROUP BY outcome;
-- -- Expected result: ~268 diabetic (35%), ~500 healthy (65%)
-- Compare average measurements between diabetic and healthy patients
-- This is VERY powerful for understanding which factors matter most
-- SELECT 
--     Outcome,
--     ROUND(AVG(Glucose), 2) AS avg_glucose,
--     ROUND(AVG(BMI), 2) AS avg_bmi,
--     ROUND(AVG(Age), 2) AS avg_age,
--     ROUND(AVG(BloodPressure), 2) AS avg_blood_pressure,
--     ROUND(AVG(Insulin), 2) AS avg_insulin
-- FROM patients
-- GROUP BY Outcome;
-- This is a POWERFUL business query — find patients who need immediate attention
-- High risk = glucose over 140 AND age over 45
-- ALTER TABLE patients 

-- This is a POWERFUL business query — find patients who need immediate attention
-- High risk = glucose over 140 AND age over 45
-- SELECT 
--     patient_id,
--     age,
--     glucose,
--     bmi,
--     outcome AS has_diabetes
-- FROM patients
-- WHERE glucose > 140 AND age > 45
-- ORDER BY glucose DESC;
-- -- These are the most at-risk patients your system flags as urgent
-- SELECT * FROM patients LIMIT 10;
-- Categorize patients by BMI (WHO standard categories)
-- This shows the obesity landscape in our dataset
-- SELECT 
--     CASE 
--         WHEN bmi < 18.5 THEN 'Underweight'
--         WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal Weight'
--         WHEN bmi BETWEEN 25.0 AND 29.9 THEN 'Overweight'
--         WHEN bmi >= 30 THEN 'Obese'
--         ELSE 'Unknown'
--     END AS bmi_category,
--     COUNT(*) AS patient_count,
--     ROUND(AVG(glucose), 1) AS avg_glucose
-- FROM patients
-- WHERE bmi > 0   -- Exclude invalid zero values
-- GROUP BY bmi_category
-- ORDER BY avg_glucose DESC;
-- Analyze diabetes rate by age group
-- This creates a powerful demographic story
SELECT 
    CASE 
        WHEN age < 30 THEN 'Young (Under 30)'
        WHEN age BETWEEN 30 AND 45 THEN 'Middle (30-45)'
        WHEN age > 45 THEN 'Senior (Over 45)'
    END AS age_group,
    COUNT(*) AS total,
    SUM(outcome) AS diabetic_count,
    ROUND(SUM(outcome) * 100.0 / COUNT(*), 1) AS diabetes_rate_percent
FROM patients
GROUP BY age_group
ORDER BY diabetes_rate_percent DESC;







ADD COLUMN patient_id INT AUTO_INCREMENT PRIMARY KEY FIRST;
-- These are the most at-risk patients your system flags as urgent








