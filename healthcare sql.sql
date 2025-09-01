--Bed Occupancy Count

SELECT Bed_Occupancy, COUNT(*) AS Total_Occupancy
FROM Healthcare
GROUP BY Bed_Occupancy;


--Feedback Volume for Each Doctor

SELECT Doctor, COUNT(Feedback) AS Feedback_Count
FROM Healthcare
GROUP BY Doctor
ORDER BY Feedback_Count DESC;

--Diagnosis Type Distribution

SELECT Diagnosis, COUNT(*) AS Total_Patients
FROM Healthcare
GROUP BY Diagnosis
ORDER BY Total_Patients DESC;


--Billing Amount vs Health Insurance Amount (per Diagnosis)

SELECT Diagnosis,
       SUM([Billing_Amount]) AS Total_Billing,
       SUM([Health_Insurance_Amount]) AS Total_Insurance
FROM Healthcare
GROUP BY Diagnosis
ORDER BY Total_Billing DESC;


--Average Stay Duration (Admit to Discharge)

SELECT AVG(DATEDIFF(DAY, Admit_Date, Discharge_Date)) AS Avg_Stay_Days
FROM Healthcare;


--Patients with Upcoming Follow-ups (Next 30 Days)

SELECT Patient_ID, Doctor, [Followup_Date]
FROM Healthcare
WHERE [Followup_Date] BETWEEN GETDATE() AND DATEADD(DAY, 30, GETDATE());


--Top 5 Highest Billing Patients

SELECT TOP 5 Patient_ID, Diagnosis, [Billing_Amount]
FROM Healthcare
ORDER BY [Billing_Amount] DESC;


