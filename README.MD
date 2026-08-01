# Customer Retention Analytics - Churn Prediction

![Customer Churn Dashboard](images/dashboard.png)

---

## 📌 Project Overview

Customer retention is a major challenge for subscription-based businesses. This project analyzes customer behavior and builds a machine learning model to predict customers who are likely to churn.

The project combines:

- Data preprocessing
- Exploratory Data Analysis (EDA)
- SQL analysis
- Machine Learning classification models
- Power BI dashboarding

The goal is to identify churn patterns and provide actionable insights that can help businesses improve customer retention strategies.

---

## 🎯 Business Problem

Customer churn directly impacts revenue and growth.

This project aims to answer:

- Which customers are most likely to leave?
- What factors influence customer churn?
- Which services have higher churn rates?
- How can businesses improve retention?

---

## 📂 Dataset

**Dataset:** Customer Churn Dataset

The dataset contains customer demographics, account information, subscribed services, and churn status.

### Important Features:

- Customer demographics
- Tenure
- Contract type
- Internet services
- Monthly charges
- Payment methods
- Customer support services
- Churn status

---

## 🛠 Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Scikit-learn
- SQL
- SQLite
- Power BI

---

# 🔎 Exploratory Data Analysis

Performed analysis to understand customer behavior and identify churn patterns.

### Correlation Analysis

![Correlation Matrix](images/correlation_matrix.png)

---

### Feature-Level Churn Analysis

Analyzed how different services affect customer retention.

Example:

- Customers without online security showed higher churn tendencies.

![Online Security Analysis](images/churn_online_security.png)

---

# 🤖 Machine Learning Model

Built and compared multiple classification models:

## Models Used

1. Logistic Regression
2. Random Forest Classifier
3. Decision Tree Classifier


## Model Performance Comparison

![Model Comparison](images/ml_model_comparison.png)


### Evaluation Metrics:

- Accuracy
- Precision
- Recall
- F1 Score
- ROC-AUC Score

---

# 📊 Power BI Dashboard

Created an interactive dashboard to visualize:

- Customer churn distribution
- Customer demographics
- Service-wise churn patterns
- Retention insights

![Power BI Dashboard](images/dashboard.png)

---

# 💡 Key Insights

- Customers with shorter tenure showed higher churn probability.
- Certain service combinations were associated with increased churn.
- Contract type played an important role in customer retention.
- Customer support features influenced churn behavior.

---

# 📁 Project Structure

```
Customer-Retention-Analytics/

├── dataset/
│   └── customers_raw.csv

├── notebook/
│   └── Customer_Churn_Analytics.ipynb

├── power bi/
│   └── customer_churn.pbix

├── sql/
│   ├── retail.db
│   └── queries.sql

├── images/
│   ├── ml_model_comparison.png
│   ├── dashboard.png
│   ├── churn_online_security.png
│   └── correlation_matrix.png

└── README.md
```

---

# 🚀 Future Improvements

- Deploy the churn prediction model using Flask/FastAPI.
- Create a real-time customer risk scoring system.
- Experiment with advanced ML algorithms.
- Add explainable AI techniques to understand model predictions.