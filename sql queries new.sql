SELECT * FROM healthcaredb.cleaned_healthcare_dataset;
-- Total Patient by Department --
SELECT Department, COUNT(*) AS Total_Patients
FROM cleaned_healthcare_dataset
GROUP BY Department;

-- Average Billing from Post Treatment Plan --
SELECT Post_Treatment_Plan,
       ROUND(AVG(Billing_Amount), 2) AS Avg_Billing
FROM cleaned_healthcare_dataset
GROUP BY Post_Treatment_Plan;

 -- Average Recovery Days by Department --
 
SELECT Department,
       ROUND(AVG(Recovery_Days), 2) AS Avg_Recovery
FROM cleaned_healthcare_dataset
GROUP BY Department;

-- Readmission Rate by Treatment Plan --

SELECT Post_Treatment_Plan,
       ROUND(SUM(CASE WHEN Readmitted = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Readmission_Rate
FROM cleaned_healthcare_dataset
GROUP BY Post_Treatment_Plan;

-- High-Cost, Long-Stay Patients --

SELECT Patient_ID, Department, Treatment, Recovery_Days, Billing_Amount
FROM cleaned_healthcare_dataset
WHERE Recovery_Days > 15 AND Billing_Amount > 75000
ORDER BY Billing_Amount DESC;

-- Monthly Admission Trend --

SELECT MONTH(Admission_Date) AS Month, COUNT(*) AS Admissions
FROM cleaned_healthcare_dataset
GROUP BY MONTH(Admission_Date)
ORDER BY Month;

 -- Treatment Plan B with Readmission --
 
SELECT Patient_ID, Department, Treatment, Recovery_Days, Billing_Amount
FROM cleaned_healthcare_dataset
WHERE Post_Treatment_Plan = 'B' AND Readmitted = 'Yes';

-- Department-wise Avg Billing & Readmission Rate --

SELECT Department,
       ROUND(AVG(Billing_Amount), 2) AS Avg_Billing,
       ROUND(SUM(CASE WHEN Readmitted = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Readmission_Rate
FROM cleaned_healthcare_dataset
GROUP BY Department;

-- Treatment-wise Avg Recovery & Billing--

SELECT Treatment,
       ROUND(AVG(Recovery_Days), 2) AS Avg_Recovery,
       ROUND(AVG(Billing_Amount), 2) AS Avg_Billing
FROM cleaned_healthcare_dataset
GROUP BY Treatment
ORDER BY Avg_Billing DESC;
-- Simulated Join: Patients with High Billing and Long Recovery--

SELECT Patient_ID, Gender, Age, Department, Treatment, Recovery_Days, Billing_Amount
FROM cleaned_healthcare_dataset
WHERE Recovery_Days > 15 AND Billing_Amount > 75000;


-- Monthly Admission + Billing --

SELECT MONTH(Admission_Date) AS Month,
       COUNT(*) AS Total_Admissions,
       ROUND(SUM(Billing_Amount), 2) AS Total_Billing
FROM cleaned_healthcare_dataset
GROUP BY MONTH(Admission_Date)
ORDER BY Month;


 -- Nested Query for Average Billing by Treatment Plan (within Departments)--



-- SQL Query: Patient-wise Cost by Treatment Type --

SELECT 
    Patient_ID,
    Treatment,
    ROUND(SUM(Billing_Amount), 2) AS Total_Cost
FROM 
    cleaned_healthcare_dataset
GROUP BY 
    Patient_ID, Treatment
ORDER BY 
    Treatment, Total_Cost DESC;
    
  --  Patient-wise Total Spend --

SELECT 
    Patient_ID,
    ROUND(SUM(Billing_Amount), 2) AS Total_Spend
FROM 
    cleaned_healthcare_dataset
GROUP BY 
    Patient_ID
ORDER BY 
    Total_Spend DESC;
    
 --   Top 5 Most Expensive Treatments (Avg) --

SELECT 
    Treatment,
    ROUND(AVG(Billing_Amount), 2) AS Avg_Cost
FROM 
    cleaned_healthcare_dataset
GROUP BY 
    Treatment
ORDER BY 
    Avg_Cost DESC
LIMIT 5;
