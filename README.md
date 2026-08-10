# Customer Transaction & RFM Analytics

> SQL and Google BigQuery analysis of customer transactions and engagement data to identify customer value, behavioural segments and targeted business opportunities.

## Project Snapshot

**Role:** Data / Business Analyst  
**Project:** Customer Transaction & RFM Analytics  
**Duration:** Jul 2025 – Oct 2025  
**Location:** Melbourne, Australia  
**Tools:** SQL | Google BigQuery  
**Focus:** Customer Analytics | RFM Segmentation | Data Analysis | Business Insights

---

## Project Overview

This project analysed customer and transaction data to understand product performance, purchasing behaviour, customer value and engagement patterns.

The analysis combined transaction-level and customer engagement data to identify commercially valuable customer groups and translate behavioural patterns into targeted retention and cross-selling recommendations.

The project followed an end-to-end analytical workflow:

**Business Questions → Data Quality → Data Preparation → SQL Analysis → RFM Modelling → Customer Segmentation → Business Insights → Recommendations**

---

## Business Problem

Transaction data can show what customers purchased, but transaction volume alone does not explain which customers are most valuable, how recently they purchased, how frequently they return or how engagement differs between customer groups.

The project addressed this problem by using SQL to transform customer and transaction records into measurable customer-value and engagement indicators.

The analysis focused on determining:

- which products generated the strongest customer activity;
- which customers represented the highest commercial value;
- how customers differed across recency, frequency and monetary behaviour;
- how customer engagement varied between value segments; and
- how these findings could support retention and cross-selling decisions.

---

## Key Business Questions

1. Which products demonstrate the strongest customer reach, transaction volume and customer ratings?
2. Which customers generate the highest value based on purchasing behaviour?
3. How can customers be segmented using Recency, Frequency and Monetary measures?
4. How do email, advertising and chatbot engagement patterns differ across customer segments?
5. Which customer groups should be prioritised for retention, cross-selling or engagement strategies?

---

## Data Quality & Preparation

Before performing the customer analysis, relevant transaction attributes were assessed for missing values.

Data-quality checks covered fields including:

- Customer ID
- Transaction Date
- Quantity
- Average Price
- Delivery Charges
- Discount Percentage

A cleaned transaction view was created in SQL to provide a reusable analytical dataset.

Missing delivery charges and discounts were handled without removing otherwise usable transactions, while records missing essential analytical fields were excluded from subsequent analysis.

This created a consistent foundation for product, customer-value and segmentation analysis.

---

## SQL Techniques

The analysis applied SQL techniques including:

- `CREATE OR REPLACE VIEW`
- `COUNT()`
- `COUNT(DISTINCT)`
- `AVG()`
- `GROUP BY`
- `ORDER BY`
- `JOIN`
- Common Table Expressions (`WITH`)
- `CASE WHEN`
- Date calculations
- Financial calculations
- Window functions
- `NTILE()`
- Customer-level aggregation

These techniques were combined to move from raw transaction records to customer-level business insights.

---

## Product Performance Analysis

Product performance was evaluated using three key measures:

- unique customers purchasing each product;
- total transaction volume; and
- average transaction rating.

The analysis identified several products with substantial customer activity.

### Key Findings

- **Nest Learning Thermostat 3rd Gen – USA** recorded **1,736 transactions** with an average customer rating of approximately **4.11**.
- **Nest Cam Outdoor Security Camera** reached **723 unique customers**.
- **Nest Learning Thermostat 3rd Gen – USA** reached **721 unique customers**.
- **Nest Cam Indoor Security Camera** reached **703 unique customers**.

This provided a combined view of product reach, purchasing activity and customer feedback rather than relying on a single performance measure.

---

## RFM Customer Value Analysis

Customer value was analysed using the **Recency, Frequency and Monetary (RFM)** framework.

### Recency

Measured the number of days since each customer's most recent transaction.

### Frequency

Measured purchasing frequency using distinct transaction dates.

### Monetary Value

Calculated customer monetary value using transaction information including:

**Quantity × Average Price + Delivery Charges – Applicable Discounts**

This created customer-level measures that could be compared consistently across the customer base.

---

## RFM Segmentation

SQL window functions were used to transform customer-level RFM measures into quintile rankings.

`NTILE(5)` assigned customers to five groups for each RFM dimension.

The resulting scores were combined into RFM codes and translated through business rules into five customer segments:

| Segment | Business Interpretation |
|---|---|
| Platinum | Highest recency, frequency and monetary performance |
| Gold | High-value customers with strong overall purchasing behaviour |
| Silver | Moderate customer value and engagement |
| Bronze | Lower purchasing frequency/value but still active |
| Other | Lower or inconsistent purchasing activity |

---

## Customer Segment Results

The segmentation identified substantial differences in customer value.

### Platinum

- **62 customers**
- Highest RFM classification
- Average monetary value: approximately **$6,871.30**

### Gold

- **156 customers**
- Average monetary value: approximately **$3,242.38**
- Highest average email opens: approximately **5.03**

### Silver

- **231 customers**
- Average monetary value: approximately **$2,017**

### Bronze

- **345 customers**
- Average monetary value: approximately **$1,132**

### Other

- **623 customers**
- Average monetary value: approximately **$746.61**

The analysis demonstrated a clear difference between the highest-value Platinum segment and the much larger lower-value customer population.

---

## Customer Engagement Analysis

RFM segmentation was extended beyond purchasing behaviour by integrating customer engagement data.

Customer segments were joined with engagement measures including:

- Email Opens
- Advertising Clicks
- Chatbot Usage
- Monetary Value

This enabled comparison between customer financial value and digital engagement behaviour.

### Selected Findings

**Platinum customers**

- Average monetary value: **$6,871.30**
- Average chatbot usage: **3.13**
- Average advertising engagement: **2.16**

**Gold customers**

- Average monetary value: **$3,242.38**
- Highest average email opens: **5.03**

**Other customers**

- Largest segment with **623 customers**
- Average monetary value: **$746.61**

The analysis showed that customer value and digital engagement varied considerably between segments, supporting differentiated customer strategies rather than a single approach across the entire customer base.

---

## Business Recommendations

### 1. Prioritise High-Value Customer Retention

Platinum and Gold customers demonstrated substantially higher monetary value and meaningful engagement across digital channels.

Recommended actions included:

- targeted loyalty benefits;
- personalised product bundles;
- early access to relevant products; and
- targeted communication through appropriate digital channels.

### 2. Develop Cross-Selling Opportunities

Silver and Bronze customers represented sizeable customer groups with moderate purchasing value.

Recommended actions included:

- targeting these customers with highly rated and popular products;
- using purchasing behaviour to personalise product recommendations;
- developing campaigns designed to increase repeat purchasing; and
- monitoring movement between customer-value segments over time.

These recommendations were developed from the analytical findings and represent proposed business actions rather than measured post-implementation outcomes.

---

## Business Analysis Perspective

The project demonstrates how a broad commercial question can be translated into structured analytical requirements and measurable decision-support outputs.

The approach connected:

**Business Problem → Data Requirements → Data Quality → KPI Development → Customer Segmentation → Insight → Recommendation**

Rather than treating SQL as an isolated technical exercise, the analysis used SQL to answer specific business questions and convert transaction data into information suitable for customer-management decisions.

---

## Key Outcomes

- Built a reusable cleaned transaction dataset using SQL.
- Analysed product performance across customer reach, transaction volume and ratings.
- Developed customer-level Recency, Frequency and Monetary measures.
- Applied SQL window functions to create quintile-based customer segmentation.
- Classified customers into five commercially interpretable value segments.
- Identified **62 Platinum customers averaging approximately $6.9K in monetary value compared with approximately $747 across the 623-customer lowest-value segment**.
- Integrated customer-value and digital-engagement measures through SQL joins.
- Converted analytical findings into targeted retention and cross-selling recommendations.

---

## Skills Demonstrated

`Business Analysis` `SQL` `Google BigQuery` `Data Analysis` `Data Cleaning` `Data Quality` `Customer Analytics` `RFM Analysis` `Customer Segmentation` `CTEs` `SQL JOINs` `Window Functions` `NTILE` `KPI Analysis` `Customer Behaviour Analysis` `Business Insights` `Decision Support`

---

## Repository Structure

```text
customer-rfm-analytics-sql/
│
├── README.md
│
├── sql/
│   ├── 01_data-quality.sql
│   ├── 02_data-preparation.sql
│   ├── 03_product-analysis.sql
│   ├── 04_rfm-analysis.sql
│   ├── 05_customer-segmentation.sql
│   └── 06_engagement-analysis.sql
│
└── images/
    └── customer-segmentation-summary.png
