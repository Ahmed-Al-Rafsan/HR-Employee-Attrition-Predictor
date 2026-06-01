<div align="center">

# 🧑‍💼 HR Employee Attrition Predictor

### Predicting Employee Turnover Risk Using Machine Learning
**`Python` · `SQL` · `Power BI` · `Machine Learning`**

[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikit-learn&logoColor=white)](https://scikit-learn.org/)

[![Watch the Walkthrough](https://img.shields.io/badge/▶_Watch_Full_Walkthrough-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/V1bS9olSKx8)

*A Data Analyst portfolio project that turns 1,470 employee records into a clear, actionable retention strategy.*

</div>

---

## 📑 Table of Contents

- [The Story Behind This Project](#-the-story-behind-this-project)
- [Business Problem](#-business-problem)
- [Dataset](#-dataset)
- [Tools & Tech Stack](#️-tools--tech-stack)
- [Project Workflow](#-project-workflow)
- [Machine Learning Approach](#-machine-learning-approach)
- [Key Findings](#-key-findings)
- [Power BI Dashboard](#-power-bi-dashboard)
- [SQL Analysis](#-sql-analysis)
- [Business Recommendations](#-business-recommendations)
- [Repository Structure](#-repository-structure)
- [How to Reproduce](#-how-to-reproduce)
- [About Me](#-about-me)

---

## 💡 The Story Behind This Project

Before I became a Data Analyst, I spent around **three years working in HR** — across organisational development, recruitment, payroll, admin, and a management trainee programme.

During those years, I kept seeing the same thing: good employees leaving. Sometimes the salary was competitive. Sometimes the environment looked fine from the outside. But people still left — and the business kept absorbing the cost of replacing them.

The question stayed with me: **why do employees leave, and can we see it coming before they hand in their notice?**

This project is my answer. It combines my **HR domain knowledge** with **data analytics and practical machine learning** to turn that question into something measurable, predictable, and — most importantly — preventable.

> **My goal here is not to build a complex data science model.** It is to show how a Data Analyst can use machine learning as a *practical business tool* — and then translate the results into language that an HR Director can act on.

---

## 🎯 Business Problem

Employee attrition is expensive. Replacing a single employee can cost a significant share of their annual salary in recruitment, onboarding, and lost productivity. Yet most organisations only react **after** an employee resigns.

This project addresses three questions an HR leader actually cares about:

1. **Who** is most likely to leave?
2. **Why** are they leaving — what are the real drivers?
3. **What** should HR do about it, starting today?

---

## 📊 Dataset

| Detail | Description |
|--------|-------------|
| **Source** | [IBM HR Analytics Employee Attrition Dataset (Kaggle)](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) |
| **Rows** | 1,470 employees |
| **Columns** | 27 features (after preparation) |
| **Target** | `Attrition` (Yes / No) |
| **Type** | Real-world, anonymised HR data |

---

## 🛠️ Tools & Tech Stack

<div align="center">

| Layer | Tools |
|:-----:|:-----:|
| **Data Cleaning & ML** | Python · pandas · NumPy · scikit-learn |
| **Visualisation (EDA)** | Matplotlib · Seaborn |
| **Database & Querying** | MySQL |
| **BI & Dashboarding** | Power BI · DAX · Power Query |

</div>

---

## 🔄 Project Workflow

This project followed a structured, end-to-end analytics pipeline:

```
┌──────────────┐   ┌──────────────┐   ┌──────────────┐   ┌──────────────┐
│  1. Data     │ → │  2. Visual   │ → │  3. Feature  │ → │  4. ML       │
│  Understanding│   │     EDA      │   │  Engineering │   │  Modelling   │
└──────────────┘   └──────────────┘   └──────────────┘   └──────────────┘
        ↓                                                        ↓
┌──────────────┐   ┌──────────────┐   ┌──────────────┐   ┌──────────────┐
│  8. Power BI │ ← │  7. SQL      │ ← │  6. Risk     │ ← │  5. Feature  │
│   Dashboard  │   │  Analysis    │   │  Scoring     │   │  Importance  │
└──────────────┘   └──────────────┘   └──────────────┘   └──────────────┘
```

| Phase | What I Did |
|-------|------------|
| **1 · Data Understanding** | Inspected shape, data types, and distributions; checked data quality |
| **2 · Visual EDA** | Built 8 charts to surface attrition patterns (overtime, tenure, department, etc.) |
| **3 · Feature Engineering** | Created `AgeGroup` and `TenureGroup` bands to add business context |
| **4 · ML Modelling** | Trained Logistic Regression (baseline) + Random Forest (primary), `class_weight='balanced'` |
| **5 · Feature Importance** | Extracted the top drivers of attrition from the Random Forest model |
| **6 · Risk Scoring** | Scored every employee with an `Attrition_Probability` and a `Risk_Tier` (High / Medium / Low) |
| **7 · SQL Analysis** | Answered 11 real HR business questions in MySQL |
| **8 · Power BI Dashboard** | Built a 2-page interactive dashboard with 8 DAX measures |

---

## 🤖 Machine Learning Approach

As a **Data Analyst — not a Data Scientist** — I deliberately kept the modelling **interpretable and business-focused** rather than chasing complexity.

| Model | Role | Why I Chose It |
|-------|------|----------------|
| **Logistic Regression** | Baseline | Simple, transparent, easy to explain to stakeholders |
| **Random Forest** | Primary | Strong performance + built-in **feature importance** for the "why" |

I used `class_weight='balanced'` because attrition is an **imbalanced problem** — far fewer people leave than stay — and I wanted the model to pay proper attention to the minority class (the leavers).

The model output two things that power the rest of the project:
- **`Attrition_Probability`** — a 0–1 likelihood score for every employee
- **`Risk_Tier`** — a simple, HR-friendly label: **High**, **Medium**, or **Low Risk**

> 📌 **Model performance:** Detailed evaluation metrics (accuracy, precision, recall, confusion matrix) are documented in the [Jupyter notebook](P4_HR_Attrition_Predictor.ipynb). Because this is an imbalanced classification problem, **recall on the leaver class** was prioritised over raw accuracy.

---

## 🔑 Key Findings

Based on the analysis of all 1,470 employees:

| Metric | Value |
|--------|-------|
| **Total Employees** | 1,470 |
| **Total Leavers** | 237 |
| **Overall Attrition Rate** | **16.1%** |
| **Average Tenure of Leavers** | 5.1 years |

### Where attrition is highest
- 🔴 **Sales department** — the highest attrition rate (~20%)
- 🔴 **Sales Representatives** — the single highest-risk role (~40% attrition)
- Female employees left at a slightly higher rate (17.0%) than male employees (14.8%)

### Top drivers of attrition (from the model)
`Age` · `DailyRate` · `TotalWorkingYears` · `DistanceFromHome` · `YearsAtCompany` · `YearsWithCurrManager` · `PercentSalaryHike` · `NumCompaniesWorked` · `StockOptionLevel` · `YearsInCurrentRole`

### Risk distribution across the workforce

| Risk Tier | Employees |
|-----------|-----------|
| 🔴 **High Risk** | 344 |
| 🟠 **Medium Risk** | 352 |
| 🟢 **Low Risk** | 774 |

---

## 📈 Power BI Dashboard

A 2-page interactive dashboard built with **8 custom DAX measures**, designed to be read by both technical and non-technical stakeholders.

### Page 1 — Executive Overview
*High-level KPIs, attrition by department, gender, and job role, with interactive slicers.*

![Power BI Dashboard - Executive Overview](Screenshot%202026-06-01%20011048.png)

### Page 2 — Risk Analysis
*Colour-coded risk KPIs, the Top 20 highest-risk employees, risk distribution by department, and the Top 10 attrition drivers.*

![Power BI Dashboard - Risk Analysis](Screenshot%202026-06-01%20011102.png)

**DAX measures built:** `Total Employees` · `Total Leavers` · `Total Stayers` · `Attrition Rate %` · `Average Tenure Leavers` · `Overtime Attrition %` · `High / Medium / Low Risk Count` · `Income Gap`

> 📂 The full Power BI file is available here: [`HR_Attrition_Dashboard.pbix`](HR_Attrition_Dashboard.pbix)

---

## 🗄️ SQL Analysis

I wrote **11 SQL queries** in MySQL — each one answering a question a real HR Director would ask. The final query joins the employee data with the machine learning output to produce a prioritised watchlist.

| # | Business Question |
|---|-------------------|
| Q1 | What is the overall attrition rate? |
| Q2 | Which department has the highest attrition rate? |
| Q3 | How does working overtime affect attrition? |
| Q4 | Which job roles have the highest attrition rate? |
| Q5 | Do newer employees leave more than long-tenured ones? |
| Q6 | How do departments rank against each other? |
| Q7 | Which departments have attrition above the company average? |
| Q8 | Do lower-paid employees leave more than higher-paid ones? |
| Q9 | Do employees overdue for promotion leave more? |
| Q10 | Do less satisfied employees leave more? |
| Q11 | **Who are the Top 20 employees most likely to leave?** (ML + SQL JOIN) |

> 📄 View all queries: [`p4_HR_Attrition_Project.sql`](p4_HR_Attrition_Project.sql)

---

## 💼 Business Recommendations

The whole point of this project is **action**. Based on the findings, here is what HR should do:

1. **🎯 Prioritise the 344 High-Risk employees.** These are named, specific people — not a statistic. HR can have retention conversations *before* they resign.
2. **🏢 Investigate the Sales department first.** With ~20% attrition and Sales Reps at ~40%, this is where the bleeding is worst. Review workload, targets, and management.
3. **⏰ Review the overtime policy.** Overtime is a clear driver — either reduce it or compensate it fairly.
4. **🌱 Strengthen support for junior employees.** Younger employees, earlier in their careers, are the most likely to leave. Better onboarding and early-career development can help.
5. **💰 Close the income gap.** Leavers tend to earn less than stayers — a targeted salary review for at-risk roles is worth modelling.

> *"We can't stop every resignation. But now we know **who**, **where**, and **why** — and that gives HR the power to act before it's too late."*

---

## 📁 Repository Structure

```
HR-Employee-Attrition-Predictor/
│
├── P4_HR_Attrition_Predictor.ipynb      # Python: cleaning, EDA, feature engineering, ML
├── p4_HR_Attrition_Project.sql          # 11 SQL business queries (MySQL)
├── HR_Attrition_Dashboard.pbix          # Power BI dashboard (2 pages, 8 DAX measures)
├── P4_HR_Attrition_Scored.csv           # ML-scored dataset (probability + risk tier)
├── P4_HR_Attrition_Complete_Manual.docx # Full project manual & methodology
├── Screenshot 2026-06-01 011048.png     # Dashboard Page 1 — Executive Overview
├── Screenshot 2026-06-01 011102.png     # Dashboard Page 2 — Risk Analysis
└── README.md
```

---

## ⚙️ How to Reproduce

1. **Clone the repository**
   ```bash
   git clone https://github.com/Ahmed-Al-Rafsan/HR-Employee-Attrition-Predictor.git
   ```
2. **Install Python dependencies**
   ```bash
   pip install pandas numpy matplotlib seaborn scikit-learn
   ```
3. **Run the notebook** — open `P4_HR_Attrition_Predictor.ipynb` in Jupyter and run all cells.
4. **Explore the SQL** — load the data into MySQL and run `p4_HR_Attrition_Project.sql`.
5. **Open the dashboard** — open `HR_Attrition_Dashboard.pbix` in Power BI Desktop.

---

## 👤 About Me

**Ahmed Al Rafsan** — Data Analyst based in Melbourne, Australia 🇦🇺

I bring an unusual combination to data: **Aeronautical Engineering** + an **MBA in Human Resource Management** + a **Master's in Business Information Systems (Data Analytics)**. That mix means I can think like an engineer, understand people, and speak the language of business — all through data.

This is **Project 4** in a growing portfolio of real-world analytics projects.

<div align="center">

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ahmed-al-rafsan-/)
[![YouTube](https://img.shields.io/badge/YouTube-Subscribe-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@AhmedAlRafsan)
[![Email](https://img.shields.io/badge/Gmail-Contact-EA4335?style=for-the-badge&logo=gmail&logoColor=white)](mailto:ahmed.rafsan108@gmail.com)

⭐ *If you found this project useful, consider giving it a star!*

</div>
