/*==============================================================
PROJECT: BANK LOAN PORTFOLIO ANALYSIS
DATABASE: LoanAnalytics
PURPOSE: Analyze bank loan data to evaluate loan performance,
identify lending trends, and assess portfolio risks.
==============================================================*/

-- ==============================================================
-- 1. DATABASE CREATION
-- ==============================================================

-- Switch to the master database
USE master;
GO

-- Drop the existing database if it already exists
-- Set the database to SINGLE_USER to disconnect active sessions

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'LoanAnalytics')
BEGIN
ALTER DATABASE LoanAnalytics SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE LoanAnalytics;
END;
GO

-- Create a new database for loan analysis
CREATE DATABASE LoanAnalytics;
GO

-- Switch to the newly created database
USE LoanAnalytics;
GO

-- ==============================================================
-- 1.1. DATA IMPORT
-- ==============================================================

-- Import the bank loan dataset from a CSV file into SQL Server
-- using the SQL Server Import and Export Wizard.

-- The imported table is named: financial_loans

-- ==============================================================
-- 1.2. FINAL TABLE CREATION FOR ANALYSIS
-- ==============================================================/

-- Created a final analysis table 

SELECT *,
CASE
WHEN loan_status IN ('Fully Paid', 'Current')
THEN 'Good Loan'
ELSE 'Bad Loan'
END AS GoodLoan_vs_BadLoan
INTO financial_loans_final
FROM financial_loans;

--- =============================================================
-- 2. BUSINESS QUESTIONS AND SQL ANALYSIS
-- ==============================================================

-- ==============================================================
-- 2.1 DASHBOARD 1: SUMMARY
-- ==============================================================/

-- 2.1.1 KEY PERFORMANCE INDICATORS (KPIs)

SELECT
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Loan_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Total_Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Total_Amount_Received,
FORMAT(AVG(int_rate), '0.00%') AS Average_Interest_Rate,
FORMAT(AVG(dti), '0.00%') AS Average_DTI_Ratio
FROM financial_loans_final;

-- 2.1.2  GOOD LOAN VS BAD LOAN ANALYSIS

-- GOOD LOAN KPIs

SELECT
FORMAT(COUNT(id) / 1000.0, '0.0K') AS GoodLoan_Applications,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS GoodLoan_Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS GoodLoan_Amount_Received,
FORMAT(COUNT(id) * 1.0 /
(SELECT COUNT(id) FROM financial_loans_final), '0.0%') AS GoodLoan_Percentage
FROM financial_loans_final
WHERE GoodLoan_vs_BadLoan = 'Good Loan';

-- BAD LOAN KPIs

SELECT
FORMAT(COUNT(id) / 1000.0, '0.0K') AS BadLoan_Applications,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS BadLoan_Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS BadLoan_Amount_Received,
FORMAT(COUNT(id) * 1.0 /
(SELECT COUNT(id) FROM financial_loans_final), '0.0%') AS BadLoan_Percentage
FROM financial_loans_final
WHERE GoodLoan_vs_BadLoan = 'Bad Loan';

-- 2.1.3  LOAN STATUS GRID VIEW

SELECT
loan_status,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount,
FORMAT(AVG(int_rate), '0.00%') AS Average_Interest_Rate,
FORMAT(AVG(dti), '0.00%') AS Average_DTI_Ratio
FROM financial_loans_final
GROUP BY loan_status
ORDER BY loan_status;


-- ==============================================================
-- DASHBOARD 2.2 : OVERVIEW
-- ==============================================================

-- 2.2.1 MONTHLY TRENDS BY ISSUE DATE (LINE CHART)

SELECT
MONTH(issue_date) AS Month,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount
FROM financial_loans_final
GROUP BY MONTH(issue_date)
ORDER BY MONTH(issue_date);

-- 2.2.2 REGIONAL ANALYSIS BY STATE (FILLED MAP)

SELECT
address_state,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount
FROM financial_loans_final
GROUP BY address_state
ORDER BY address_state;

-- 2.2.3 LOAN TERM ANALYSIS (DONUT CHART)

SELECT
term,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount
FROM financial_loans_final
GROUP BY term
ORDER BY term;

-- 2.2.4 EMPLOYEE LENGTH ANALYSIS (BAR CHART)

SELECT
emp_length,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount
FROM financial_loans_final
GROUP BY emp_length
ORDER BY emp_length;

-- 2.2.5 LOAN PURPOSE BREAKDOWN (BAR CHART)

SELECT
purpose,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount
FROM financial_loans_final
GROUP BY purpose
ORDER BY purpose;

-- 2.2.6 HOME OWNERSHIP ANALYSIS (TREE MAP)

SELECT
home_ownership,
FORMAT(COUNT(id) / 1000.0, '0.0K') AS Total_Application,
FORMAT(SUM(loan_amount) / 1000000.0, '$0.0M') AS Funded_Amount,
FORMAT(SUM(total_payment) / 1000000.0, '$0.0M') AS Received_Amount
FROM financial_loans_final
GROUP BY home_ownership
ORDER BY home_ownership;
