# HR Attrition Intelligence & Employee Retention Analytics System

## Project Overview

Employee attrition is a critical business challenge that impacts productivity, recruitment costs, workforce stability, and organizational knowledge retention.

This project analyzes employee attrition patterns using Python, SQL Server, Excel, and Power BI to identify key drivers of employee turnover, validate business hypotheses, and develop a risk-based employee retention framework.

The final solution provides HR teams with actionable insights, employee risk segmentation, and executive dashboards to support data-driven retention strategies.

---

# Business Problem

The HR department wanted to understand:

- Why employees leave the organization
- Which employee groups are most vulnerable to attrition
- Which workplace factors influence turnover
- How retention initiatives should be prioritized

The goal was to transform workforce data into actionable business intelligence.

---

# Project Objectives

- Measure overall employee attrition
- Identify high-risk departments
- Analyze overtime impact on attrition
- Analyze salary impact on employee turnover
- Evaluate job satisfaction influence
- Investigate age and tenure patterns
- Validate business hypotheses statistically
- Develop an Employee Risk Scoring Framework
- Build executive dashboards for decision-making

---

# Dataset Information

### Dataset

IBM HR Analytics Employee Attrition Dataset

### Dataset Size

| Metric               | Value |
| -------------------- | ----: |
| Records              |  1470 |
| Features             |    35 |
| Numerical Features   |    26 |
| Categorical Features |     9 |

### Target Variable

Attrition

| Status | Percentage |
| ------ | ---------: |
| No     |     83.88% |
| Yes    |     16.12% |

---

# Tech Stack

### Programming & Analytics

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SciPy

### Database

- Microsoft SQL Server

### Reporting & Visualization

- Microsoft Excel
- Power BI

### Development Environment

- Jupyter Notebook
- VS Code

---

# Project Architecture

```text
Business Understanding
        ↓
Data Profiling
        ↓
Exploratory Data Analysis
        ↓
Hypothesis Testing
        ↓
Feature Engineering
        ↓
Risk Scoring Framework
        ↓
SQL Analytics Layer
        ↓
Excel Dashboard
        ↓
Power BI Dashboard
        ↓
Business Recommendations
```

---

# Repository Structure

```text
HR_Attrition_Analytics_System/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── docs/
|   ├── Analysis_Journal.md
│   ├── Business_Questions.md
|   └── Hypothesis.md
|
├── excel/
|   └── HR_Attrition_Analyrics.xlsx
|    
├── notebooks/
│   ├── 01_Data_Profiling.ipynb
│   ├── 02_EDA.ipynb
│   ├── 03_Hypothesis_Testing.ipynb
│   └── 04_Risk_Scoring.ipynb
│
├── powerbi/
│   └── HR_Attrition_Dashboard.pbix
|
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_analysis_queries.sql
│   └── 03_views.sql
│
└── visuals/
    ├── excel_dashboard_page1.png
    ├── excel_dashboard_page2.png
    ├── powerbi_page1.png
    └── powerbi_page2.png

```

---

# Business Questions

1. Which department experiences the highest attrition?
2. Does overtime increase employee turnover?
3. Is salary related to employee attrition?
4. Does job satisfaction influence attrition?
5. Do employees leave within the first few years?
6. Which age groups are most vulnerable?
7. Can high-risk employee groups be identified?

---

# Key Findings

## Department Analysis

| Department             | Attrition Rate |
| ---------------------- | -------------: |
| Sales                  |         20.63% |
| Human Resources        |         19.05% |
| Research & Development |         13.84% |

### Insight

Sales experiences the highest attrition and should be prioritized for retention-focused interventions.

---

## Overtime Analysis

| Overtime Status | Attrition Rate |
| --------------- | -------------: |
| Yes             |         30.53% |
| No              |         10.44% |

### Insight

Employees working overtime are nearly three times more likely to leave.

---

## Salary Analysis

| Salary Band | Attrition Rate |
| ----------- | -------------: |
| Low         |         28.61% |
| Medium      |         12.03% |
| High        |         10.80% |

### Insight

Lower-paid employees represent a significant retention risk segment.

---

## Job Satisfaction Analysis

| Satisfaction Level | Attrition Rate |
| ------------------ | -------------: |
| 1                  |         22.84% |
| 2                  |         16.43% |
| 3                  |         16.52% |
| 4                  |         11.33% |

### Insight

Attrition decreases as employee satisfaction increases.

---

## Tenure Analysis

| Tenure Group | Attrition Rate |
| ------------ | -------------: |
| 0–2 Years   |         28.85% |
| 3–5 Years   |         13.82% |
| 6–10 Years  |         12.28% |
| 10+ Years    |          8.13% |

### Insight

Employee turnover is concentrated during the first two years of employment.

---

## Age Analysis

| Age Group | Attrition Rate |
| --------- | -------------: |
| 18–25    |         35.77% |
| 26–35    |         19.14% |
| 36–45    |          9.19% |
| 46–60    |         12.45% |

### Insight

Employees aged 18–25 represent the highest-risk demographic.

---

# Statistical Validation

| Test                          | Result      |
| ----------------------------- | ----------- |
| Overtime vs Attrition         | Significant |
| Department vs Attrition       | Significant |
| Salary vs Attrition           | Significant |
| Tenure vs Attrition           | Significant |
| Job Satisfaction vs Attrition | Significant |

The statistical tests confirmed that the major patterns observed during exploratory analysis are statistically significant.

---

# Employee Risk Scoring Framework

A custom risk scoring model was developed using validated attrition drivers.

### Risk Factors

- Overtime
- Low Salary
- Low Job Satisfaction
- Short Tenure
- Young Age

### Risk Segmentation

| Risk Band   | Employees |
| ----------- | --------: |
| Low Risk    |       741 |
| Medium Risk |       547 |
| High Risk   |       182 |

### Attrition Validation

| Risk Band   | Attrition Rate |
| ----------- | -------------: |
| Low Risk    |          7.39% |
| Medium Risk |         17.38% |
| High Risk   |         50.60% |

The framework successfully identified employees at elevated attrition risk.

---

# Dashboards

## Excel Executive Dashboard

Features:

- KPI Summary
- Pivot Analysis
- Conditional Formatting
- Executive Insights

### Screenshot

![Excel Dashboard](visuals/excel_dashboard_page1.png)

---

## Power BI Dashboard

### Page 1 – Executive Overview

Features:

- KPI Cards
- Department Analysis
- Salary Analysis
- Overtime Impact
- Risk Distribution

![Power BI Dashboard](visuals/powerbi_page1.png)

---

### Page 2 – Attrition Drivers & Risk Analytics

Features:

- Risk KPI Cards
- Age Analysis
- Tenure Analysis
- Job Satisfaction Analysis
- Risk Band Analysis
- High Risk Employee Table
- Retention Recommendations

![Power BI Dashboard](visuals/powerbi_page2.png)

---

# Business Recommendations

1. Reduce overtime dependency through workload balancing.
2. Review compensation structures for lower salary employees.
3. Strengthen onboarding and mentoring during the first two years.
4. Improve employee engagement and satisfaction programs.
5. Prioritize retention efforts for High Risk employees.

---

# Project Deliverables

- Data Profiling Report
- Exploratory Data Analysis
- Hypothesis Testing Framework
- Employee Risk Scoring Model
- SQL Analytics Layer
- Excel Dashboard
- Power BI Dashboard
- Analysis Journal
- Final Business Report

---

# Author

**Samarth Mishra**

Computer Science Engineering Student
Aspiring Data Analyst | Data Engineering Enthusiast

---

# License

This project is intended for educational and portfolio purposes.
