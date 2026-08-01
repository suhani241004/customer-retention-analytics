Business Question:

How many customers are leaving the company?

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE WHEN Churn='Yes'
        THEN 1 ELSE 0 END
    ) AS churned_customers,

    ROUND(
        SUM(
            CASE WHEN Churn='Yes'
            THEN 1 ELSE 0 END
        ) *100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customers_clean;

------------------------------------------------------------------------------------------------------------------
Business Question:

Should we focus retention efforts on certain plans?

SELECT
Contract,
COUNT(*) AS customers,

SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END) AS churned,

ROUND(
SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END)*100.0/COUNT(*),
2
) AS churn_rate

FROM customers_clean

GROUP BY Contract

ORDER BY churn_rate DESC;

------------------------------------------------------------------------------------------------------------------
Business Question:

Are senior citizens or dependents more risky?

SELECT

CASE
WHEN SeniorCitizen=1 THEN 'Senior'
ELSE 'Non Senior'
END AS customer_type,

COUNT(*) total,

SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END) churned

FROM customers_clean

GROUP BY customer_type;

------------------------------------------------------------------------------------------------------------------
Business Question:

Are new customers leaving more?

WITH tenure_groups AS
(
SELECT *,
CASE
WHEN tenure <12 THEN '0-1 Year'
WHEN tenure BETWEEN 12 AND 36 THEN '1-3 Years'
ELSE '3+ Years'
END AS tenure_group

FROM customers_clean
)

SELECT
tenure_group,

COUNT(*) customers,

ROUND(
SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END)*100.0/COUNT(*),
2
) churn_rate

FROM tenure_groups

GROUP BY tenure_group;

------------------------------------------------------------------------------------------------------------------
Business Question:

Which service customers are unhappy with?

WITH service_churn AS
(
SELECT
InternetService,

COUNT(*) customers,

SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END) churned

FROM customers_clean

GROUP BY InternetService
)

SELECT *,

RANK() OVER(
ORDER BY churned DESC
) AS churn_rank

FROM service_churn;

------------------------------------------------------------------------------------------------------------------
Business Question:

Which expensive customers are leaving?

SELECT *

FROM customers_clean

WHERE Churn='Yes'

AND MonthlyCharges >
(
SELECT AVG(MonthlyCharges)
FROM customers_clean
)

ORDER BY MonthlyCharges DESC;

------------------------------------------------------------------------------------------------------------------
Business Question:

Is payment behavior linked with churn?

SELECT

PaymentMethod,

COUNT(*) customers,

ROUND(
AVG(
CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END
)*100,
2
) churn_percentage


FROM customers_clean

GROUP BY PaymentMethod

ORDER BY churn_percentage DESC;

------------------------------------------------------------------------------------------------------------------
Create a risk score.

SELECT

customerID,

tenure,

MonthlyCharges,

Contract,

CASE

WHEN tenure <12
AND Contract='Month-to-month'
AND MonthlyCharges>70
THEN 'High Risk'

WHEN tenure <24
THEN 'Medium Risk'

ELSE 'Low Risk'

END AS Risk_Category


FROM customers_clean;

------------------------------------------------------------------------------------------------------------------
Business Question:

Which churned customers cost the most revenue?

SELECT

customerID,

MonthlyCharges

FROM customers_clean

WHERE Churn='Yes'

ORDER BY MonthlyCharges DESC

LIMIT 10;

------------------------------------------------------------------------------------------------------------------
Running churn trend by tenure

WITH churn_by_tenure AS
(
SELECT

tenure,

COUNT(*) churned

FROM customers_clean

WHERE Churn='Yes'

GROUP BY tenure
)

SELECT

tenure,

churned,

SUM(churned)
OVER(
ORDER BY tenure
) cumulative_churn

FROM churn_by_tenure;

------------------------------------------------------------------------------------------------------------------
Business Question:

Does customer support reduce churn?

SELECT

TechSupport,

ROUND(
AVG(
CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END
)*100,
2
) churn_rate

FROM customers_clean

GROUP BY TechSupport;

------------------------------------------------------------------------------------------------------------------

Create customer retention categories

SELECT

customerID,

CASE

WHEN Churn='Yes'
THEN 'Lost Customer'

WHEN tenure>36
THEN 'Loyal Customer'

ELSE 'Active Customer'

END AS customer_status


FROM customers_clean;

------------------------------------------------------------------------------------------------------------------
