# 🏦 Bank Loan Analysis | SQL & Power BI

---

## 📌 **INTRODUCTION**

This project focuses on analyzing bank loan data using **SQL and Power BI** to gain insights into lending activities, loan performance, and borrower trends.



SQL was used to answer key business questions and derive meaningful insights, while Power BI was used to develop an interactive dashboard featuring KPIs and visualizations to track loan applications, good and bad loans, funded and received amounts, interest rates, and DTI ratios.



The ultimate goal is to evaluate loan portfolio performance, identify potential lending risks, and support informed, data-driven financial decisions.

---

## 🎯 **BUSINESS PROBLEM**

The bank faces challenges in monitoring loan applications, evaluating loan performance, managing lending risks, and ensuring efficient fund utilization. The absence of a centralized reporting system makes it difficult for management to gain a clear picture of overall lending activities.



The bank requires a consolidated view of its loan portfolio to track loan distribution, evaluate good and bad loan performance, monitor repayments, and identify key factors contributing to loan defaults. This is essential for maintaining a healthy loan portfolio, minimizing financial risks, and making informed lending decisions.

---

## ❓ **KEY BUSINESS QUESTIONS**

- What is the bank's overall loan portfolio performance?
- What is the distribution of good and bad loans, and how do they compare in terms of applications, funded and received amount?
- How does loan performance vary across different loan statuses?
- Which months and geographical regions (states) generates the highest number of loan applications, funded and received amounts?
- How does loan purpose impact the distribution of loan applications, funded amounts, and amounts received?
- Which loan terms, employment categories, and home ownership types have the highest number of applications, loan funding, and amounts received?

---

## 🛠️ **TECHNICAL SKILLS**

- SQL Server (SSMS)
- Microsoft Power BI
- DAX (Data Analysis Expressions)
- Dynamic KPI Development
- Field Parameters
- Interactive Dashboard Development
- Page Navigator
- SQL Query Writing & Business Analysis
  
---

## 📊 **DASHBOARD PREVIEW**

### **1. Summary Dashboard**

![Summary Dashboard](docs/Dashboard%201.png)

### **2. Overview Dashboard**

![Overview Dashboard](docs/Dashboard%202.png)

---

## ⚙️ **PROJECT WORKFLOW**

### **1. SQL Data Analysis**

- **Database Setup:** Created a database and a table in SQL Server.
- **Data Import:** Imported the bank loan dataset from a CSV file into the SQL table.
- **Data Transformation:** Created a GoodLoan_vs_BadLoan column using a SQL CASE statement to classify loans.
- **KPI Analysis:** Calculated key metrics, including loan applications, funded amounts, received amounts, average interest rate, and DTI ratio.
- **Business Analysis:** Analyzed loan performance by status, month, state, term, purpose, employment length, and home ownership.

### **2. Power BI Dashboard Development**

- **Data Preparation:** Connected Power BI to SQL Server and prepared data for reporting.
- **DAX Measure Development:** Created measures for key performance indicators and Good vs. Bad Loan analysis.
- **Dynamic Reporting:** Implemented Field Parameters to switch between loan applications, funded amounts, and received amounts.
- **Interactive Features:** Added slicers, Reset Filters functionality, and Page Navigation.
- **Dashboard Development:** Designed a two-page interactive report:
  - **Summary:** KPI Cards, Good vs. Bad Loan Analysis, and Loan Status Grid.
  - **Overview:** Monthly Trends, Regional Analysis, Loan Term, Employment Length, Loan Purpose, and Home Ownership Analysis.

---

## 📊 **KEY FINDINGS**

### 1. Overall Loan Portfolio Performance

#### Key Findings – **Overall Performance**

| KPI                    | Value   |
| ---------------------- | ------- |
| Total Loan Application | **38.6K**   |
| Total Funded Amount    | **$435.8M** |
| Total Amount Received  | **$473.1M** |
| Average Interest Rate  | **12.05%**  |
| Average DTI Ratio      | **13.33%**  |

---

### 2. Good vs. Bad Loan Analysis

#### **Key Findings – Good vs. Bad Loan Analysis**

| **Loan Category** | **Applications** | **Funded Amount** | **Amount Received** | **Loan Percentage Distribution** |
| ------------- | ------------ | ------------- | --------------- | ---------------------------- |
| Good Loan     | 33.2K        | $370.2M       | $435.8M         | 86.2%                        |
| Bad Loan      | 5.3K         | $65.5M        | $37.3M          | 13.8%                        |

#### **Summary & Insights**

**Good Loans dominate the portfolio**, contributing the majority of applications and financial returns, while Bad Loans highlight potential credit risk due to lower recovery against the amount funded.

---

### 3. Loan Status Analysis

#### **Key Findings – Loan Status Analysis**

| **Loan Status**     | **Key Business Insight**                                                                                                       |
| --------------- | -------------------------------------------------------------------------------------------------------------------------- |
| **Fully Paid**  | Represents the bank's **strongest loan segment**, recording **32.1K applications, $351.4M in funding, and $411.6M in repayments.** |
| **Charged Off** | Accounts for **5.3K applications and $65.5M funded**, but only **$37.3M received**, indicating a **$28.2M repayment shortfall.**       |
| **Current**     | Represents **1.1K active applications with $18.9M funded and $24.2M received**, reflecting ongoing loan repayments.            |

#### **Summary & Insights**

The bank's loan portfolio is **primarily** driven by **Fully Paid loans**. However, Charged Off loans indicate potential credit risk due to the substantial gap between funded and received amounts, while Current loans represent the bank's ongoing lending activity.

---

### 4. Monthly & Geographical Loan Performance

#### **Key Findings**

**a. Monthly Loan Performance**

- **December (Month 12)** recorded the highest loan application volume at **4.3K**, with the highest funded amount of **$54.0M** and received amount of **$58.1M**.
- Loan activity shows a consistent upward trend throughout the year, with applications and funding reaching their peak in December.

**b. Geographical Loan Performance**

- **California (CA)** leads all states with **6.9K applications, $78.5M in funded loans, and $83.9M in received amounts.**
- **New York (NY)** ranks second in application volume, with **3.7K applications, $42.1M funded, and $46.1M received.**
- **Florida (FL)** follows with **2.8K applications, $30.0M funded, and $31.6M received.**

#### **Summary & Insights**

**December was the strongest month for loan activity**, recording the highest applications, funded amount, and received amount. Geographically, **California emerged as the leading state** across all three metrics, followed by New York and Florida, indicating a higher concentration of lending activity in these regions.

---

### 5. Loan Purpose Analysis

#### **Key Findings – Loan Purpose Analysis**

- **Debt Consolidation dominates loan demand**, accounting for **18.2K applications, $232.5M in funded loans, and $253.8M in received amounts**, making it the bank's largest lending segment.
- **Credit Card loans represent the second-largest category**, with **5.0K applications and $58.9M funded**, highlighting another significant area of borrowing demand.
- **Home Improvement and Other purposes show considerable demand**, generating **$33.4M and $31.2M in funded loans**, respectively.
- **Small Business loans show a funding-recovery gap**, with **$24.1M funded against $23.8M received**, indicating that the amount received is slightly below the amount disbursed.
- **Educational and Renewable Energy loans have the lowest demand**, with only **0.3K and 0.1K applications**, respectively.

#### **Summary & Insights**

**Debt Consolidation is the primary driver of the bank's lending portfolio**, contributing the largest share of applications and financial volume. Credit Card, Home Improvement, and Other loans also represent notable borrowing segments, while Educational and Renewable Energy loans account for minimal lending activity.

---

### 6. Borrower & Loan Characteristics Analysis

#### **Key Findings – Borrower & Loan Characteristics**

**a. Loan Term Analysis**

- **36-month loans** dominate application volume, with **28.2K applications, $273.0M funded, and $294.7M received.**
- **60-month loans** account for **10.3K applications** but have a higher average funding per application, with **$162.7M funded and $178.4M received.**

**b. Employment Length Analysis**

- Borrowers with **10+ years of employment** recorded the highest activity, with **8.9K applications, $116.1M funded, and $125.9M received.**
- Borrowers with **less than 1 year of employment** followed with **4.6K applications and $44.2M in funded loans.**
- Overall, borrowers with longer employment histories, particularly **10+ years**, represent the largest employment category across all three metrics.

**c. Home Ownership Analysis**

- **Renters** recorded the highest application volume at **18.4K**, with **$185.8M funded and $201.8M received.**
- **Mortgage holders** followed closely with **17.2K applications**, but recorded the highest funded amount (**$219.3M**) and received amount (**$238.5M**).
- **Borrowers who own their homes** accounted for **2.8K applications**, with **$29.6M funded and $31.7M received.**
- **NONE and OTHER** categories represent negligible application volumes.

#### **Summary & Insights**

**36-month loans are the most preferred loan term**, while borrowers with **10+ years of employment** represent the largest employment segment. Among home ownership categories, **renters lead in application volume**, whereas **mortgage holders contribute the highest funded and received amounts.**

---

## 📌 END OF PROJECT


