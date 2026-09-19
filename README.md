# Customer Segmentation & Analytics Engine

A data analytics platform for evaluating e-commerce transaction dynamics, customer loyalty segments, and promotional effectiveness. By leveraging SQL for structured data extraction/aggregation and Python (Pandas/Seaborn) for metric baselining and RFM segmentation, this repository delivers granular customer behavior insights to optimize retention strategies.

---

## Technical Stack & Architecture

* **Database / Query Engine:** SQL (ANSI / MySQL / PostgreSQL compatible)
* **Data Processing & Analytics:** Python 3.x, Pandas, NumPy
* **Data Visualization:** Seaborn, Matplotlib
* **Source Dataset:** E-Commerce Customer Transactions (`Dataset.csv` / `customer_transactions` table) containing purchase history, spending, review ratings, subscription status, and promotional usage.

---

## Analytics & Methodology Framework

### 1. Data Health Check & Metric Baselines
Automated data health check routines clean column schemas, quantify missing values (e.g., missing `review_rating` entries), and establish operational metric baselines (`purchase_amount_usd`, `previous_purchases`, `review_rating`).

### 2. Category Performance & Loyalty Value Analysis
SQL aggregation calculates total revenue, average order value (AOV), historical touchpoints, and average satisfaction ratings grouped across product categories.

### 3. Strategic RFM Segmentation
Customers are categorized into four tactical segments using quartile-based scoring (`NTILE(4)` in SQL, `pd.qcut` in Python) on purchase frequency (`previous_purchases`) and monetary value (`purchase_amount_usd`):

| Segment | Frequency Score ($F$) | Monetary Score ($M$) | Strategic Focus |
| :--- | :--- | :--- | :--- |
| **Champions / Core Users** | $\ge 3$ | $\ge 3$ | Key revenue drivers; prioritize loyalty rewards. |
| **High-Frequency Value Seekers** | $\ge 3$ | $< 3$ | Upsell high-margin products. |
| **High-Value Churn Risk** | $< 3$ | $\ge 3$ | Targeted win-back campaigns and white-glove support. |
| **Dormant / Low Value** | $< 3$ | $< 3$ | Low-cost re-engagement or passive retargeting. |

### 4. Retention Levers Evaluation
Structural analytics quantify the performance of retention levers, comparing subscriber vs. non-subscriber engagement and measuring the impact of promotional codes on average order value and customer touchpoints.

---

## Repository Structure

```text
├── SQL(Customer Segmentation & Analysis).sql  # Database schema & analytical SQL queries
├── Analysis_Notebook.ipynb                   # Python data health checks, RFM model, & visualizations
├── Dataset.csv                               # Transactional dataset (input)
├── strategic_segments.png                     # Visual distribution of customer RFM tiers
├── subscription_impact.png                   # Boxplot chart of subscription vs. touchpoints
└── README.md                                 # Project documentation
