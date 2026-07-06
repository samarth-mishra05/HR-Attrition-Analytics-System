# HR Attrition Intelligence & Employee Retention Analytics System

## Project Information

**Project Start Date**: 02 June 2026

**Dataset**:
IBM HR Analytics Employee Attrition Dataset

## Objective:
Identify factors driving employee attrition and provide actionable retention recommendations.

---------------------------------------------------

# Phase 1 - Data Understanding

**Date**: 02 June 2026

## Objective:
Initial dataset exploration and business understanding.

## Dataset Shape:
- **Rows**: 1470
- **Columns**: 35

## Departments Identified:
- Human Resources
- Research & Development
- Sales

**Attrition Values**:
- Yes
- No

## Initial Observations:
- Dataset appears structured and clean.
- Attrition is the target variable.
- Dataset contains both employee demographic and workplace-related features.

## Potential Drivers of Attrition:
- Salary
- Overtime
- Job Satisfaction
- Work Life Balance
- Years At Company
- Department

## Business Questions:
1. Which department has the highest attrition?
2. Does overtime increase attrition?
3. Is salary related to employee turnover?
4. Do employees leave early in their tenure?
5. Does job satisfaction influence attrition?

## Columns Identified for Removal:
- EmployeeCount
- Over18
- StandardHours
- EmployeeNumber

## Reason:
EmployeeCount, Over18, and StandardHours contain only one unique value.
EmployeeNumber is an identifier and provides no business value for analysis.

## Conclusion:
Dataset appears suitable for further profiling and analysis.

---

# Phase 2 - Data Profiling

**Date**: 03 June 2026

## Objective:
Data quality assessment and profiling.

## Data Types:
- Numerical Columns: 26
- Categorical Columns: 9

## Missing Values:
- No missing values detected.

## Duplicate Records:
- 0 duplicate records found.

---

# Summary Statistics:

## Age:
- Minimum: 18
- Maximum: 60
- Average: 36.92

## Monthly Income:
- Minimum: 1009.0
- Maximum: 19999.0
- Average: 6502.93

## Years At Company:
- Average: 7.00

---

# Target Variable Distribution:

## Attrition:
- Yes: 16.122%
- No: 83.87%
The target variable is imbalanced, with approximately 84% employees retained and only 16% employees leaving the organization.

## Observations:
- Dataset is highly imbalanced.
- Majority employees did not leave.
- Salary distribution appears positively skewed.
- Employee age ranges from early career to near-retirement.

## Conclusion:
Dataset is clean and ready for exploratory analysis.

---

# Phase 3 - Exploratory Data Analysis (EDA)

**Date**: 04 June 2026

## Objective

Identify key drivers of employee attrition and validate business hypotheses through exploratory data analysis.

---

# Analysis 1: Department-wise Attrition Analysis

## Business Question

Which department experiences the highest attrition rate?

## Hypothesis

Employees in the Sales department experience higher attrition compared to other departments.

## Methodology

- Created a cross-tabulation between Department and Attrition.
- Calculated department-wise attrition percentages.
- Visualized results using a bar chart.

## Evidence

| Department | Attrition Rate (%) |
|------------|-------------------|
| Sales | 20.62 |
| Human Resources | 19.04 |
| Research & Development | 13.83 |

## Observation

Sales department exhibits the highest attrition rate at 20.62%, followed by HR at 19.04%. Research & Development has the lowest attrition rate at 13.83%.

## Business Interpretation

Employees in customer-facing and people-management functions appear more likely to leave than employees in technical roles. Sales employees may experience higher workload pressure, aggressive targets, or performance-related stress.

## Recommendation

Conduct deeper analysis of workload, compensation, overtime, and satisfaction levels within the Sales department.
 
## Conclusion

The Sales department demonstrates the highest employee turnover and should be prioritized for retention-focused interventions.

---

# Analysis 2: Overtime Impact Analysis

## Business Question

Does overtime increase employee attrition?

## Hypothesis

Employees working overtime are more likely to leave the organization.

## Methodology

- Created a cross-tabulation between OverTime and Attrition.
- Calculated attrition percentages.
- Visualized results using a bar chart.

## Evidence

| Overtime Status | Attrition Rate (%) |
|-----------------|-------------------|
| Yes | 30.52 |
| No | 10.43 |

## Observation

Employees working overtime exhibit an attrition rate nearly three times higher than employees who do not work overtime.

## Business Interpretation

Excessive workload and reduced work-life balance appear to significantly increase employee resignation risk. Overtime is one of the strongest indicators of employee turnover in the dataset.

## Recommendation

Implement overtime monitoring, workload balancing initiatives, and manager-level intervention programs for employees consistently working overtime.

## Conclusion

Overtime is a major contributor to employee attrition and represents one of the strongest retention risk factors identified in the analysis.

---

# Analysis 3: Salary Band Analysis

## Business Question

Do lower-paid employees leave more frequently?

## Hypothesis

Employees in lower salary bands have higher attrition rates.

## Methodology

- Created salary bands using MonthlyIncome.
- Calculated attrition percentages by salary group.
- Visualized results using a bar chart.

## Salary Band Definition

| Salary Band | Monthly Income |
|-------------|---------------|
| Low | < 3000 |
| Medium | 3000 - 7000 |
| High | > 7000 |

## Evidence

| Salary Band | Attrition Rate (%) |
|-------------|-------------------|
| Low | 28.60 |
| Medium | 12.03 |
| High | 10.80 |

## Observation

Employees in the low salary band exhibit attrition rates more than twice those of employees in medium and high salary groups.

## Business Interpretation

Compensation appears to be a significant retention factor. Employees with lower salaries may perceive limited financial growth opportunities and may be more likely to seek alternative employment.

## Recommendation

Review compensation structures and market competitiveness for lower-paid employee segments.

## Conclusion

Lower salary employees represent a high-risk attrition group and should be targeted through compensation and career growth initiatives.

---

# Analysis 4: Job Satisfaction Analysis

## Business Question

Does job satisfaction influence employee attrition?

## Hypothesis

Employees with lower job satisfaction scores are more likely to leave.

## Methodology

- Calculated attrition rate across satisfaction levels.
- Visualized relationship using a line chart.

## Evidence

| Job Satisfaction Score | Attrition Rate (%) |
|------------------------|-------------------|
| 1 | 22.83 |
| 2 | 16.42 |
| 3 | 16.51 |
| 4 | 11.32 |

## Observation

Attrition decreases as job satisfaction increases. Employees with the highest satisfaction score have approximately half the attrition rate of employees with the lowest satisfaction score.

## Business Interpretation

Job satisfaction is negatively associated with employee turnover. Dissatisfied employees are significantly more likely to seek employment elsewhere.

## Recommendation

Conduct periodic employee engagement surveys and implement action plans to improve workplace satisfaction.

## Conclusion

Job satisfaction is an important retention factor and should be actively monitored by HR teams.

---

# Analysis 5: Tenure Analysis

## Business Question

At what stage of employment do employees leave most frequently?

## Hypothesis

Most attrition occurs during the first few years of employment.

## Methodology

- Created tenure groups using YearsAtCompany.
- Calculated attrition percentages for each tenure group.
- Visualized results using a bar chart.

## Evidence

| Tenure Group | Attrition Rate (%) |
|--------------|-------------------|
| 0-2 Years | 28.85 |
| 3-5 Years | 13.82 |
| 6-10 Years | 12.27 |
| 10+ Years | 8.13 |

## Observation

Attrition is highest during the first two years of employment and consistently declines as employee tenure increases.

## Business Interpretation

The organization experiences an early-tenure attrition challenge. Employees who remain beyond their first few years are significantly more likely to stay long-term.

## Recommendation

Strengthen onboarding programs, mentorship initiatives, and early-career development opportunities during the first two years of employment.

## Conclusion

Early-tenure employees represent a critical retention risk segment.

---

# Analysis 6: Age Group Analysis

## Business Question

Which age group exhibits the highest attrition?

## Hypothesis

Younger employees experience higher attrition rates.

## Methodology

- Created age groups.
- Calculated attrition percentages by age category.
- Visualized results using a bar chart.

## Evidence

| Age Group | Attrition Rate (%) |
|-----------|-------------------|
| 18-25 | 34.78 |
| 26-35 | 19.14 |
| 36-45 | 9.18 |
| 46-60 | 12.45 |

## Observation

Employees aged 18-25 exhibit the highest attrition rate by a substantial margin.

## Business Interpretation

Younger employees are more likely to explore alternative opportunities, pursue further education, or seek accelerated salary growth and career advancement.

## Recommendation

Develop targeted retention strategies including mentorship, career progression frameworks, and skill development programs for younger employees.

## Conclusion

Employees aged 18-25 represent the highest-risk demographic segment for attrition.

---

# Hypothesis Validation

| Hypothesis | Status |
|------------|---------|
| H1: Overtime increases attrition | ✅ Validated |
| H2: Lower salary employees have higher attrition | ✅ Validated |
| H3: Low job satisfaction increases attrition | ✅ Validated |
| H4: Sales department experiences higher attrition | ✅ Validated |
| H5: Most attrition occurs within first few years | ✅ Validated |

---

# Phase 3 Executive Summary

## Key Finding 1: Overtime is the Strongest Attrition Driver

### Evidence

Employees working overtime have an attrition rate of 30.52% compared to 10.43% for employees not working overtime.

### Business Impact

Employees working overtime are approximately three times more likely to leave the organization.

---

## Key Finding 2: Compensation Significantly Influences Retention

### Evidence

Low salary employees exhibit an attrition rate of 28.60% compared to approximately 11% for high salary employees.

### Business Impact

Lower-paid employees represent a major attrition risk segment.

---

## Key Finding 3: Early-Career Employees are Most Vulnerable

### Evidence

Employees aged 18-25 show an attrition rate of 34.78%, while employees with 0-2 years of tenure show an attrition rate of 28.85%.

### Business Impact

Attrition is heavily concentrated among younger and recently hired employees.

---

# Phase 3 Conclusion

The analysis identified four major attrition drivers:

1. Overtime
2. Low Compensation
3. Low Job Satisfaction
4. Early Career Stage (Young Age and Low Tenure)

The highest-risk employee profile is:

- Age: 18-25 years
- Tenure: 0-2 years
- Salary Band: Low
- Overtime: Yes
- Department: Sales

This profile will be used in the next phase to build an Employee Risk Segmentation Framework and Attrition Risk Score Model.

---

# Phase 4 - Excel Dashboard Development

## Objective

Develop an executive-level Excel dashboard to summarize key workforce and attrition metrics.

---

## Dashboard Components

### KPI Cards

The dashboard includes five key performance indicators:

- Total Employees
- Attrition Count
- Attrition Rate
- Average Salary
- Average Tenure

---

### Attrition Analysis Sections

The dashboard summarizes attrition trends across:

- Department
- Overtime Status
- Salary Band
- Job Satisfaction
- Tenure Group
- Age Group

---

### Conditional Formatting

Applied Red-Yellow-Green conditional formatting to attrition rates:

- Red = High Attrition Risk
- Yellow = Medium Attrition Risk
- Green = Low Attrition Risk

This enables rapid identification of high-risk employee segments.

---

### Business Insights Panel

Created an executive summary section highlighting the most important findings:

- Overtime is the strongest attrition driver.
- Low salary employees exhibit higher turnover.
- Employees in their first two years are most vulnerable.
- Younger employees demonstrate the highest attrition rates.
- Sales records the highest departmental attrition.

---

## Outcome

The Excel dashboard provides a consolidated executive view of workforce health and employee retention performance.

# Phase 5: Statistical Validation & Hypothesis Testing

## Objective

Validate whether the attrition patterns observed during EDA are statistically significant.

---

## Test 1: Overtime vs Attrition

### Test Used
Chi-Square Test of Independence

### Result

- Chi-Square Statistic: 87.56
- P-Value: 8.16e-21

### Conclusion

Rejected the null hypothesis.

A statiscally significant relationship exists between overtime and employee attrition.

---

## Test 2: Department vs Attrition

### Test Used
Chi-Square Test of Independence

### Result

- Chi-Square Statistic: 10.80
- P-Value: 0.0045

### Conclusion

Rejected the null hypothesis.

Employee attrition differs significantly across departments.

---

## Test 3: Monthly Income vs Attrition

### Test Used
Point-Biserial Correlation

### Result

- Correlation Coefficient: -0.160
- P-Value: 7.15e-10

### Conclusion

Higher monthly income is associated with lower attrition.

---

## Test 4: Years At Company vs Attrition

### Test Used
Point-Biserial Correlation

### Result

- Correlation Coefficient: -0.134
- P-Value: 2.32e-07

### Conclusion

Employees with longer tenure are less likely to leave.

---

## Test 5: Job Satisfaction vs Attrition

### Test Used
Point-Biserial Correlation

### Result

- Correlation Coefficient: -0.103
- P-Value: 7.04e-05

### Conclusion

Higher job satisfaction is associated with lower attrition, although the relationship is weaker compared to other factors.

---

# Phase 6 - Employee Risk Scoring Framework

## Objective

Develop a business-oriented employee risk scoring model to identify employees most likely to leave the organization.

---

## Motivation

Exploratory analysis and statistical testing identified several significant attrition drivers:

- Overtime
- Low Salary
- Low Job Satisfaction
- Short Tenure
- Young Age
- Sales Department

These factors were converted into a practical employee risk assessment framework.

---

## Risk Score Methodology

Employees received weighted risk points based on validated attrition drivers.

### Risk Factors

| Factor | Risk Points |
|----------|----------|
| Overtime | +25 |
| Low Salary | +20 |
| Job Satisfaction = 1 | +15 |
| Tenure 0-2 Years | +20 |
| Age 18-25 | +15 |
| Sales Department | +5 |

---

## Risk Band Classification

| Risk Score | Risk Band |
|------------|------------|
| 0-20 | Low Risk |
| 25-50 | Medium Risk |
| 55+ | High Risk |

---

## Results

| Risk Band | Employee Count |
|------------|------------|
| Low Risk | 741 |
| Medium Risk | 547 |
| High Risk | 182 |

---

## Attrition Validation

| Risk Band | Attrition Rate (%) |
|------------|------------|
| Low Risk | 7.42 |
| Medium Risk | 16.82 |
| High Risk | 49.45 |

---

## Observation

Employees classified as High Risk exhibit attrition rates substantially higher than Medium and Low Risk groups.

---

## Business Interpretation

The risk model successfully differentiates employee retention risk levels and enables HR teams to proactively identify employees requiring intervention.

---

## Conclusion

The Employee Risk Scoring Framework provides a practical and explainable method for employee retention prioritization.

---

# Phase 7 - SQL Analytics & Reporting

## Objective

Reproduce key business metrics and attrition analyses using Microsoft SQL Server.

---

## KPI Analysis

Developed SQL queries for:

- Total Employees
- Attrition Count
- Attrition Rate
- Average Salary
- Average Tenure

---

## Analytical Reporting

Developed SQL reports for:

- Department Attrition Analysis
- Overtime Analysis
- Salary Band Analysis
- Job Satisfaction Analysis
- Age Group Analysis
- Tenure Analysis
- Risk Band Analysis

---

## SQL Views Created

### Department Analysis View

Provides department-level employee counts, attrition counts, and attrition rates.

---

### Risk Band Analysis View

Provides employee distribution and attrition statistics by risk category.

---

## Outcome

SQL reporting successfully replicated analytical findings and established a database-driven reporting layer suitable for business intelligence applications.

---

# Phase 8 - Power BI Dashboard Development

## Objective

Develop interactive dashboards to support executive reporting and employee retention decision-making.

---

# Dashboard Page 1

## Executive Overview

### Components

- Total Employees
- Attrition Count
- Attrition Rate
- Average Salary
- Average Tenure

### Visualizations

- Department Attrition Analysis
- Salary Attrition Analysis
- Overtime Impact Analysis
- Risk Distribution

### Executive Summary

Highlights major attrition drivers and workforce trends.

---

# Dashboard Page 2

## Attrition Drivers & Risk Analytics

### Components

- Risk KPI Cards
- Department Filter
- Job Role Filter
- Gender Filter
- Marital Status Filter
- Risk Band Filter

### Visualizations

- Age Group Analysis
- Tenure Analysis
- Job Satisfaction Analysis
- Risk Band Analysis

### High Risk Employee Table

Displays employees classified as High Risk for proactive intervention.

### Retention Recommendations

Provides actionable business recommendations derived from analytical findings.

---

## Outcome

The Power BI solution transforms analytical findings into an interactive decision-support system for HR leadership and workforce planning teams.

---

# Final Project Outcome

## Project Summary

The HR Attrition Intelligence & Employee Retention Analytics System was developed to identify employee turnover drivers and support data-driven retention strategies.

The project combined:

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Statistical Testing
- Microsoft SQL Server
- Microsoft Excel
- Power BI

to deliver a complete analytics solution.

---

## Major Findings

The analysis identified five major attrition drivers:

1. Overtime
2. Low Compensation
3. Low Job Satisfaction
4. Early Career Tenure
5. Young Employee Demographics

Employees exhibiting multiple risk factors were significantly more likely to leave the organization.

---

## Business Impact

The project provides HR teams with:

- Workforce health monitoring
- Attrition risk identification
- Employee segmentation
- Retention prioritization
- Executive decision support

---

## Key Deliverables

- Data Profiling Report
- Exploratory Data Analysis
- Hypothesis Testing Framework
- Employee Risk Scoring Model
- SQL Reporting Layer
- Excel Executive Dashboard
- Power BI Executive Dashboard

---

## Final Conclusion

The project successfully transformed employee data into actionable business intelligence and demonstrates an end-to-end analytics workflow from raw data to executive decision-making.