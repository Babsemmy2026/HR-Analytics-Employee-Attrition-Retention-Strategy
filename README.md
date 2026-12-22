# 📊 HR Analytics: Employee Attrition & Retention Analysis

## Overview

Employee attrition is a significant challenge for organisations, contributing to recruitment costs, productivity losses and the loss of valuable organisational knowledge.

This project explores employee attrition patterns using HR data to identify workforce characteristics and organisational factors associated with employee departures.

Using **MySQL, Python, Looker Studio and Power BI**, I conducted exploratory data analysis, statistical testing and interactive dashboard development to investigate employee attrition, examine retention patterns and translate findings into actionable business recommendations.

The project goes beyond overall attrition figures by investigating departmental differences, overtime patterns and job-role-specific attrition within the Sales department.

---

## Business Problem

Organisations need to understand where employee attrition is concentrated and which workforce factors are associated with employees leaving.

This analysis addresses the following business questions:

- Which departments experience the highest attrition?
- Which job roles have the highest employee turnover?
- Is overtime associated with higher employee attrition?
- Does monthly income differ between employees who leave and those who stay?
- How does job satisfaction relate to employee attrition?
- Which age groups and tenure groups experience higher attrition?
- How does marital status relate to employee retention?
- Which education levels experience higher turnover?

After the initial exploration, attrition in sales department was noticed. A deeper dive into the sales department was explored

- Does the Sales department remain an attrition outlier after considering overtime?
- Which Sales job roles experience the highest attrition, and how does overtime relate to those differences?

---

## Project Objectives

- Clean and prepare HR data for analysis.
- Conduct exploratory data analysis using MySQL.
- Investigate workforce attrition across departments, job roles and employee characteristics.
- Examine the relationship between overtime and employee departures.
- Apply statistical testing in Python to validate selected findings.
- Develop interactive dashboards in Looker Studio and Power BI.
- Translate analytical findings into practical workforce retention recommendations.

---

## Dataset

**Source:** IBM HR Analytics Employee Attrition & Performance Dataset (publicly available).

**Dataset size:**
- 1,470 employee records.
- Original dataset: 35 columns.
- Variables selected and used: 15 columns.

The analysis uses selected HR variables, including:

- Age
- Department
- Job Role
- Monthly Income
- Attrition
- Job Satisfaction
- Environment Satisfaction
- Work-Life Balance
- Overtime
- Performance Rating
- Years at Company
- Education
- Marital Status

---

## Tech Stack

| Technology | Purpose |
|---|---|
| MySQL Workbench | Data preparation, SQL querying and exploratory analysis |
| Python | Statistical analysis and hypothesis testing |
| Pandas | Data manipulation and analysis |
| SciPy | Chi-square test and independent two-sample t-test |
| Looker Studio | Interactive dashboard development |
| Power BI Desktop | Workforce analytics and interactive dashboard development |
| DAX | Calculated columns and analytical measures |
| Git & GitHub | Version control and project documentation |

---

## Project Workflow

### 1. Data Preparation

- Imported the CSV dataset into MySQL.
- Standardised column names.
- Verified data types.
- Checked missing values.
- Validated categorical variables.
- Prepared the dataset for analysis.

### 2. Exploratory Data Analysis (SQL)

SQL queries were used to investigate:

- Attrition by department.
- Attrition by job role.
- Attrition by age group.
- Attrition by tenure.
- Attrition by education level.
- Attrition by marital status.
- Monthly income distribution.
- Job satisfaction.
- Work-life balance.
- Overtime and employee attrition.

### 3. Advanced SQL Analysis: Department, Overtime and Attrition

Following the initial exploratory analysis, I conducted a deeper investigation to understand whether overtime explained the higher attrition observed in the Sales department.

The analysis involved three stages:

**Department vs Overtime vs Attrition**

Compared employee counts, employee departures and attrition rates across HR, Research & Development and Sales, separating employees who work overtime from those who do not.

**Overtime Standardisation**

Applied the overall workforce overtime distribution to each department to examine whether differences in overtime composition explained the departmental attrition gap.

**Sales Job Role vs Overtime vs Attrition**

Investigated attrition among Sales Representatives, Sales Executives and Managers, comparing overtime and non-overtime employees within each role.

This analysis provided a more detailed understanding of where attrition was concentrated within the Sales department.

### 4. Statistical Analysis (Python)

Statistical tests were conducted to assess selected relationships identified during exploratory analysis.

#### Chi-Square Test

**Business question:** Is there a statistically significant relationship between overtime and employee attrition?

**Result:**
- Alpha = 0.05
- p-value = 8.16 × 10⁻²¹
- Decision: Reject the null hypothesis.
- Conclusion: There is a statistically significant association between overtime and employee attrition.

#### Independent Two-Sample T-Test

**Business question:** Does monthly income differ between employees who stayed and those who left?

**Result:**
- Alpha = 0.02
- p-value = 4.43 × 10⁻¹³ 
- Decision: Reject the null hypothesis.
- Conclusion: Employees who left had significantly lower monthly income than employees who stayed.

---

## Dashboard Development

Two dashboard solutions were developed to communicate the analytical findings.

### 1. Looker Studio Dashboard

The original interactive dashboard provides an overview of workforce attrition and employee retention patterns.

**Dashboard pages:**

**Executive Overview**
- Attrition Rate
- Average Monthly Income
- Average Years at Company
- Employee Count
- Employees lost

**Attrition Drivers**
- Department vs Attrition
- Job Role vs Attrition
- Work-Life Balance vs Attrition
- Job Satisfaction vs Attrition

**Workforce Segmentation**
- Age Group
- Tenure Group
- Marital Status
- Education Level

### 2. Power BI Dashboard

A separate three-page Power BI dashboard was developed to provide a more detailed and interactive workforce analysis.

#### Page 1: Workforce Overview

Provides an executive-level summary of the organisation's workforce.

**Key Performance Indicators:**
- Total Employees
- Employees Lost
- Attrition Rate
- Average Monthly Income
- Average Tenure

**Visualisations:**
- Attrition Rate by Department
- Overtime vs Attrition Rate
- Average Monthly Income by Attrition
- Employee Distribution by Department

#### Page 2: Workforce Attrition Drivers

Explores employee characteristics associated with attrition.

**Visualisations:**
- Attrition Rate by Job Role
- Job Satisfaction vs Attrition
- Age Group vs Attrition
- Attrition Rate by Tenure
- Attrition Rate by Marital Status

#### Page 3: Department & Overtime Analysis

Provides a deeper investigation of departmental and job-role-specific attrition patterns.

**Visualisations:**

**Departmental Attrition by Overtime**
- Compares attrition rates between employees working overtime and those not working overtime across departments.

**Sales Attrition by Job Role and Overtime**
- Compares attrition among Sales Representatives, Sales Executives and Managers.
- Examines overtime-related differences within each job role.

**Dashboard Interactivity:**
- Department slicers.
- Job Role slicers.
- Tenure Group slicers.
- Overtime slicers.
- Synchronized slicers across dashboard pages.
- Page navigation.

---

## Key Findings

### Overall Workforce

- Total employees: 1,470.
- Employees who left: 237.
- Employees retained: 1,233.
- Overall attrition rate: 16.12%.

### Departmental Attrition

| Department | Attrition Rate |
|---|---:|
| Sales | 20.63% |
| HR | 19.05% |
| Research & Development | 13.84% |

Sales recorded the highest departmental attrition.

### Overtime and Attrition

| Overtime Status | Attrition Rate |
|---|---:|
| Yes | 30.53% |
| No | 10.44% |

Employees working overtime recorded substantially higher attrition than employees not working overtime.

### Department vs Overtime

| Department | No Overtime | Overtime |
|---|---:|---:|
| Sales | 13.84% | 37.50% |
| HR | 15.22% | 29.41% |
| R&D | 8.55% | 27.31% |

Sales recorded the highest attrition in both overtime categories.

After applying the same overall overtime distribution to each department, Sales remained highest, with a standardised attrition rate of approximately 20.53%.

This suggests that differences in overtime participation alone do not explain the higher attrition in Sales.

### Sales Job-Role Analysis

| Job Role | No Overtime | Overtime |
|---|---:|---:|
| Sales Representative | 28.81% | 66.67% |
| Sales Executive | 11.21% | 32.98% |
| Manager | 3.70% | 10.00% |

Sales Representatives recorded the highest attrition, particularly among employees working overtime.

The 66.67% attrition rate among overtime-working Sales Representatives represents 16 departures from a group of 24 employees and should therefore be interpreted with consideration of the subgroup size.

### Other Employee Characteristics

The exploratory analysis also identified relationships between attrition and:

- Monthly income.
- Age group.
- Years at company.
- Job satisfaction.
- Work-life balance.
- Marital status.
- Education level.

---

## Business Recommendations

Based on the analytical findings, the following recommendations are proposed:

### 1. Review Overtime and Workload Distribution

Investigate overtime allocation, staffing levels and workload distribution, particularly in departments with higher overtime-related attrition.

### 2. Prioritise Sales Representative Retention

Conduct a focused review of Sales Representative working conditions, performance expectations, compensation, management support and career development opportunities.

### 3. Investigate Additional Sales Attrition Drivers

Since Sales retains the highest attrition rate after overtime standardisation, management should investigate other potential contributors, including compensation competitiveness, job satisfaction and working conditions.

### 4. Strengthen Employee Engagement

Introduce regular engagement surveys, stay interviews and employee feedback initiatives to identify potential retention concerns.

### 5. Improve Workforce Monitoring

Establish regular workforce reporting to monitor employee departures, overtime participation, departmental attrition and retention performance over time.

---

## Limitations

- The dataset represents a historical workforce snapshot.
- It does not contain sufficient date information for time-based attrition analysis.
- The currency of MonthlyIncome is not specified.
- Statistical testing was conducted on selected relationships, not every observed pattern.
- The departmental overtime standardisation is a descriptive adjustment, not a causal model.
- Some employee subgroups have relatively small populations.
- The analysis identifies associations and does not establish causation.

---

## Future Improvements

- Extend statistical analysis using logistic regression and additional hypothesis testing.
- Investigate employee exit reasons and additional workforce characteristics.
- Develop an employee attrition prediction model.
- Build an employee attrition risk score.
- Connect Power BI to a live SQL database.
- Introduce time-based workforce monitoring and attrition trend analysis.
- Evaluate the effectiveness of employee retention initiatives.

---

## Skills Demonstrated

- Data Cleaning and Preparation
- MySQL
- SQL Querying
- Exploratory Data Analysis
- Advanced SQL Analysis
- Python
- Pandas
- SciPy
- Statistical Testing
- Power BI
- DAX
- Looker Studio
- Dashboard Design
- Data Visualisation
- Business Intelligence
- Business Storytelling
- HR Analytics
- Git and GitHub

---

## Project Structure

```text
HR-Attrition-Analysis/
│
├── data/
│   └── employees.csv
│
├── sql/
│   ├── data_cleaning.sql
│   ├── exploratory_analysis.sql
|   └── department_overtime_analysis.sql
│   
├── python/
│   └── statistical_analysis.py
│
├── looker_studio/
│   └── dashboard_screenshots/
│
├── power_bi/
│   ├── Attrition_Dashboard.pbix
│   ├── POWER_BI_DOCUMENTATION.md
│   └── dashboard_screenshots/
│       ├── Workforce_Overview.png
│       ├── Attrition_Drivers.png
│       └── Department_Overtime_Analysis.png
│
├── presentation/
│   └── HR_Analytics_Presentation.pdf
│
└── README.md
```

---

## Author

**Barbara Dixon**

Data Analyst interested in transforming data into actionable business insights through SQL, Python, Power BI and data visualisation.

I focus on connecting analytical findings to business questions and developing solutions that support informed decision-making.

If you found this project interesting or have feedback, feel free to connect or reach out.
