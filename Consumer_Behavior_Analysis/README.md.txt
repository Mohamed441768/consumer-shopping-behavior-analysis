# 🛍️ Consumer Shopping Behavior Analysis

An end-to-end Data Analytics project exploring customer purchasing behavior using **Python, PostgreSQL, and Power BI**.

The project analyzes 3,900 customer records to investigate spending patterns, customer segments, discount usage, subscription behavior, and product preferences.

The main objective was not only to analyze the data, but also to apply the **right tool for the right task** throughout a complete analytics workflow.

---

## 🎯 Project Objectives

- Explore customer demographics and purchasing behavior.
- Analyze average purchase amounts across different customer groups.
- Investigate discount usage and subscription patterns.
- Segment customers based on their previous purchase history.
- Identify data quality issues that could affect analysis.
- Build an interactive Power BI dashboard to communicate insights.

---

## 📂 Dataset Overview

The dataset contains:

| Attribute | Value |
|---|---:|
| Total Records | 3,900 |
| Total Columns | 18 |
| Missing Review Ratings | 37 |
| Duplicate Records | 0 |

### Dataset Features

The dataset includes customer demographics, purchase information, product categories, shipping preferences, discounts, subscriptions, and review ratings.

**Important:** Each row represents one customer record with one recorded purchase, not an individual transaction history.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and cleaning |
| Pandas | Data manipulation and preparation |
| NumPy | Numerical operations |
| PostgreSQL | Database storage and SQL analysis |
| SQL | Business analysis and customer segmentation |
| Power BI | Interactive dashboards and reporting |
| DAX | Measures and calculated columns |

---

## 🔄 Project Workflow

The project was completed in four main stages:

### 1. Python – Data Cleaning & Preparation

Used Python with Pandas and NumPy to prepare the raw dataset for analysis.

Key activities:

- Loaded and inspected the dataset.
- Checked data types and missing values.
- Checked for duplicate records.
- Handled 37 missing values in `Review Rating` using **Median Imputation**.
- Standardized inconsistent categorical values.
- Corrected the spelling inconsistency `Quaterly` to `Quarterly`.
- Prepared the cleaned dataset for database integration.

The original dataset contained 3,900 records, and all records were preserved during cleaning.

### 2. PostgreSQL – Database Development & SQL Analysis

Loaded the cleaned dataset into PostgreSQL and performed SQL analysis to answer business questions.

Key analysis areas:

- Customer demographics analysis.
- Product category distribution.
- Average purchase amount analysis.
- Discount usage comparison.
- Subscription analysis.
- Subscription rates across previous-purchase groups.
- Customer segmentation using `NTILE(3)`.

#### Customer Segmentation

Customers were grouped based on their `Previous Purchases` values:

| Segment | Previous Purchases | Customers | Average Purchase |
|---|---:|---:|---:|
| Low | 1–17 | 1,316 | $59.92 |
| Medium | 18–34 | 1,374 | $59.05 |
| High | 35–50 | 1,210 | $60.40 |

These segments were created by dividing the distinct previous-purchase values into three groups using `NTILE(3)`.

#### Subscription Analysis

Subscription rates were compared across previous-purchase groups.

A Chi-square test was performed to examine whether an association existed between previous-purchase groups and subscription status.

**Test Results:**
- Chi-square: 8.53
- Degrees of Freedom: 5
- P-value: 0.129

Since the p-value is greater than 0.05, the analysis did not find a statistically significant association.

### 3. Power BI – Dashboard Development

Connected the PostgreSQL data to Power BI and developed a two-page interactive dashboard.

#### Page 1: Overview

Provides a general overview of customer spending patterns.

**Key Performance Indicators:**
- Average Purchase Amount: $59.76
- Total Purchase Amount: $233,081
- Total Customers: 3,900
- Discount Usage: 43%

**Visualizations:**
- Average Purchase by Shipping Type.
- Average Purchase by Product Category.
- Average Purchase by Gender.
- Average Purchase by Season.
- Average Purchase: Discount vs. No Discount.

All charts use Average Purchase Amount rather than Sum, allowing more meaningful comparisons across groups.

#### Page 2: Customer Behavior Details

Focuses on customer behavior, subscription patterns, and product preferences.

**Key Performance Indicators:**
- Total Subscribers: 1,053
- Subscription Rate: 27%
- Non-Subscribers: 2,847
- Average Review Rating: 3.75

**Visualizations:**
- Product Ratings.
- Average Spending by Previous-Purchase Group.
- Customer Purchase Segments.
- Subscription Rate by Previous-Purchase Group.
- Subscribers vs. Non-Subscribers.
- Top 5 Products by Customer Count.

**Dashboard Features:**
- Interactive slicers.
- Synchronized filters across both pages.
- DAX measures.
- Calculated columns for customer segmentation.

---

## 📊 Key Findings

### 1. Overall Spending

The overall average purchase amount is **$59.76**.

Average spending remains relatively close across the analyzed customer groups.

### 2. Discount Usage

- 43% of customer records indicate discount usage.
- Average purchase amount without a discount: $60.13.
- Average purchase amount with a discount: $59.28.

The observed difference is descriptive and does not establish a causal relationship.

### 3. Seasonal Spending

| Season | Average Purchase |
|---|---:|
| Fall | $61.56 |
| Winter | $60.36 |
| Spring | $58.74 |
| Summer | $58.41 |

Fall has the highest average purchase amount, while Summer has the lowest.

### 4. Product Categories

| Category | Average Purchase |
|---|---:|
| Footwear | $60.26 |
| Clothing | $60.03 |
| Accessories | $59.84 |
| Outerwear | $57.17 |

### 5. Customer Segments

Average purchase amounts across Low, Medium, and High previous-purchase segments are relatively close, ranging from $59.05 to $60.40.

### 6. Subscription Behavior

The dataset contains 1,053 subscribers, representing approximately 27% of all customer records.

Although subscription rates vary across previous-purchase groups, the Chi-square test did not identify a statistically significant association.

---

## ⚠️ Data Quality Considerations

Several data quality issues were identified and considered during the analysis:

1. **Gender Distribution Among Subscribers:** All 1,053 subscribers are male. This limits meaningful gender-based subscription comparisons.

2. **Duplicate Discount Columns:** `Discount Applied` and `Promo Code Used` contain identical values and were treated as one analytical indicator.

3. **Missing Review Ratings:** 37 missing values were identified in `Review Rating` and filled using median imputation.

4. **No Transaction Dates:** The dataset does not contain transaction dates, making time-series and historical trend analysis impossible.

5. **Customer-Level Records:** Each row represents one customer record with one recorded purchase. Product counts therefore represent customer record counts, not transaction counts.

6. **No Cost or Margin Data:** Profitability and profit margin analysis cannot be performed.

---

## 🚧 Project Limitations

- The dataset does not provide a complete transaction history.
- No transaction dates are available for time-based analysis.
- No product cost or profit margin information is provided.
- Actual discount amounts and discount percentages are unavailable.
- All subscribers are male, limiting demographic subscription comparisons.
- Some review ratings are imputed estimates rather than original customer submissions.
- Observed differences do not establish causation.
- Statistical testing was applied to subscription status across previous-purchase groups, not to every spending comparison.

---

## 📁 Repository Structure

```text
Consumer-Shopping-Behavior-Analysis/
│
├── data/
│   └── customer_shopping_behavior.csv
│
├── notebooks/
│   └── 01_data_preparation.ipynb
│
├── sql/
│   └── analysis_queries.sql
│
├── dashboard/
│   └── consumer_behavior.pbix
│
├── screenshots/
│   ├── overview.png
│   └── details.png
│
└── README.md
```

*Note: Update the folder and file names to match the actual repository structure.*

---

## ▶️ How to Reproduce the Project

1. Clone or download this repository.
2. Install the required Python libraries:

```bash
pip install pandas numpy jupyter
```

3. Open the notebook:

```bash
jupyter notebook
```

4. Run the data preparation notebook.
5. Create a PostgreSQL database named `ConsumerBehaviorDB`.
6. Import the cleaned CSV into a table named `customer_shopping_behavior`.
7. Execute the SQL queries in `sql/analysis_queries.sql`.
8. Open the Power BI file and configure the PostgreSQL connection to your local database.

---

## 🎓 What I Learned

This project helped me gain practical experience in:

- Using Python for real-world data preparation.
- Connecting data cleaning workflows with PostgreSQL.
- Writing SQL queries to answer business questions.
- Applying customer segmentation techniques.
- Building interactive Power BI dashboards.
- Using DAX for analytical calculations.
- Identifying data quality issues before drawing conclusions.
- Documenting an end-to-end Data Analytics project.

Most importantly, I learned how different tools work together and why choosing the right tool for each stage matters.

---

## 👨‍💻 Author

**Mohamed El Sayed**

Data Analytics | Python | SQL | PostgreSQL | Power BI

[GitHub](https://github.com/Mohamed441768)

[LinkedIn](https://linkedin.com/in/mohamed-el-sayed-b5b49a33b)

---

**This project was developed as part of my continuous learning journey in Data Analytics.**