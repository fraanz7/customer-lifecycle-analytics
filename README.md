# Customer Lifecycle Analytics  
### RFM Segmentation, Cohort Retention, and Churn Analysis

## 📊 Project Overview
This project analyzes customer behavior using **Customer Lifecycle Analytics** techniques, including:

- RFM (Recency, Frequency, Monetary) Segmentation
- Cohort Retention Analysis
- Customer Churn Analysis
- Dashboard Visualization using Power BI
- SQL-based data processing and analytics

The goal is to understand customer value, retention patterns, and churn risk to support data-driven business decisions.

---

## 🎯 Business Objective
The main objectives of this project are:

- Identify high-value customers using RFM segmentation
- Analyze customer retention trends over time (cohort analysis)
- Detect potential churn behavior patterns
- Provide actionable insights to improve customer retention and revenue

---

## 📁 Dataset Information
The dataset used is based on the **Online Retail dataset**, containing transactional data:

- Invoice number
- Product details
- Quantity and price
- Customer ID
- Transaction date

📌 Files:
- `Online_Retail.xlsx` (raw data)
- `clean_retail.csv` (cleaned dataset)
- `customer_lifecycle.csv` (feature-engineered dataset)

---

## 🛠️ Tools & Technologies
- SQL (Data Cleaning & Analysis)
- Python (Data Processing & Feature Engineering)
- Power BI (Dashboard & Visualization)
- Jupyter Notebook (Exploratory Data Analysis)

---

## 🔄 Workflow

1. Data Collection (Online Retail Dataset)
2. Data Cleaning (SQL & Python)
3. Feature Engineering:
   - RFM Metrics
   - Cohort Grouping
   - Churn Labeling
4. Exploratory Data Analysis (EDA)
5. Customer Segmentation
6. Dashboard Development (Power BI)
7. Insight Generation

---

## 📊 Analytical Methods

### 1. RFM Segmentation
Customers are segmented based on:
- **Recency**: How recently a customer made a purchase
- **Frequency**: How often they purchase
- **Monetary**: How much money they spend

👉 Used to classify customers into groups such as:
- Champions
- Loyal Customers
- At Risk Customers
- Lost Customers

---

### 2. Cohort Analysis
Cohort analysis is used to track customer retention over time based on their first purchase month.

👉 Helps identify:
- Retention rate trends
- Customer lifecycle behavior
- Drop-off patterns

---

### 3. Churn Analysis
Churn analysis identifies customers who stopped making purchases after a certain period.

👉 Helps detect:
- At-risk customers
- Churn rate trends
- Retention opportunities

---

## 📈 Key Insights (Example Structure)

- High-Value Customers contributed approximately 84% of total revenue, highlighting a strong concentration of revenue among a relatively small group of customers and emphasizing the importance of customer retention strategies for this segment.
- The United Kingdom accounted for more than 80% of total revenue, indicating a significant dependence on a single market and suggesting potential opportunities for geographic diversification.
- The customer churn rate reached 33%, revealing that customer retention should be a key business priority to reduce potential revenue loss and improve long-term customer engagement.
- RFM segmentation successfully identified customer groups such as Champions, Loyal Customers, Potential Loyalists, and At-Risk Customers, enabling more targeted marketing, retention, and customer relationship strategies.

---

## 💡Business Recommendations
- Develop loyalty and reward programs to retain high-value customers who contribute the majority of revenue.
- Explore growth opportunities in international markets to reduce reliance on the United Kingdom.
- Implement proactive retention campaigns targeting customers with a high risk of churn.
- Leverage RFM segmentation to deliver personalized marketing campaigns and improve customer engagement across different customer groups.


---

## 📊 Dashboard Preview

![Dashboard](powerbi/dashboard.png)

---

## 🚀 Future Improvements
- Implement Machine Learning model for churn prediction
- Automate pipeline using Airflow / scheduled scripts
- Add customer lifetime value (CLV) modeling
- Deploy dashboard to Power BI Service

---

## 👤 Author
*Fransisco Dolok Saribu*

*Mathematics Graduate*

**Aspiring Data Analyst**


[![GitHub](https://img.shields.io/badge/GitHub-Profile-black?logo=github)](https://github.com/fraanz7)  
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?logo=linkedin)](https://www.linkedin.com/in/fransiscodoloksaribu/)

---

## 📌 Notes
This project is built for portfolio and learning purposes, focusing on end-to-end data analysis workflow from raw data to business insights.