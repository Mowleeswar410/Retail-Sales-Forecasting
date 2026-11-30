# SQL – Database Setup & Data Analysis
## Retail Sales Forecasting & Demand Intelligence

### 1. Why I used SQL

I started this project with SQL Server to understand and validate the Walmart retail sales dataset before moving into Python.

The dataset contains more than 421K sales records, along with store information and additional economic and promotional features. Instead of directly loading everything into Pandas, I wanted to understand how the data is structured and practise working with a relational database.

I used SQL mainly for:
- Storing the original CSV data in structured tables.
- Checking data quality and consistency.
- Identifying missing values and duplicate records.
- Validating relationships between datasets.
- Understanding store, department and date coverage.
- Preparing the data for further analysis.

### 2. Database setup

Created a database named `RetailSalesForecasting` and imported the three CSV files into staging tables.

| Table | Source | Records |
|---|---|---:|
| stg_Train | train.csv | 421,570 |
| stg_Features | features.csv | 8,190 |
| stg_Stores | stores.csv | 45 |

I initially kept all columns as NVARCHAR in the staging tables to preserve the imported values, including the literal `NA` entries. No cleaning or data modification was performed at this stage.

### 3. What I analysed using SQL

**A. Missing-value analysis**

Checked NULL, blank and `NA` values across the three datasets.

Findings:
- No missing values in the training dataset.
- The features dataset contains missing values in Markdown1–Markdown5, CPI and Unemployment.
- 4,140 records have all five Markdown columns missing.

I also checked missing values by year and by individual column.

The missing Markdown values are concentrated in 2010 and 2011. Markdown1 data first becomes available on 11 November 2011.

**Why it matters:** Missing values are not necessarily random. We need to understand their pattern before deciding how to handle them in Python.

**B. Negative and unusually large values**

Checked the Markdown columns for negative values and unusually large values.

Findings:
- 44 negative column-level observations across the five Markdown columns.
- 18 records contain at least one Markdown value greater than 100,000.
- MarkDown5 has a maximum value of 771,448.10.
- Several unusually large MarkDown3 values occur around November 2011 and November 2012.

I haven't removed or modified any of these values.

**Why it matters:** These observations need further investigation using distributions, percentiles and visualizations before deciding whether they are valid values or anomalies.

**C. Duplicate checks**

Checked the expected unique keys in all three tables.

| Table | Unique key | Result |
|---|---|---|
| stg_Train | Store + Dept + Date | No duplicates |
| stg_Features | Store + Date | No duplicates |
| stg_Stores | Store | No duplicates |

**Why it matters:** Duplicate records could lead to incorrect sales totals and inflated results during joins.

**D. Relationship validation**

Checked whether the datasets could be joined correctly.

- Every store in `stg_Train` exists in `stg_Stores`.
- Every sales record has a matching Store + Date record in `stg_Features`.
- Holiday indicators match between the training and features tables.

All checks returned zero unmatched records or mismatches.

**Why it matters:** This confirms that the datasets can be combined using their expected keys without unmatched sales records.

**E. Store and department analysis**

Checked the composition of the retail network.

Store distribution:

| Type | Stores |
|---|---:|
| A | 22 |
| B | 17 |
| C | 6 |

Other findings:
- 45 stores in total.
- 81 unique departments.
- Department record counts vary significantly.
- Department 65 has only 143 records across one store.
- Department 43 has only 12 records across five stores.

Store size:
- Minimum: 34,875
- Maximum: 219,622
- Average: 130,287.6

**Why it matters:** Store size and type may help explain differences in sales between stores. Unequal department coverage will also matter if I extend the project to department-level forecasting.

**F. Time and holiday coverage**

Checked the date range and weekly coverage of the training dataset.

- First date: 5 February 2010
- Last date: 26 October 2012
- Total distinct weeks: 143
- All 45 stores have exactly 143 weekly dates.

Holiday distribution:
- Holiday weeks: 10
- Non-holiday weeks: 133

**Why it matters:** Consistent weekly coverage makes store-level time-series aggregation easier. Holiday information may also help explain changes in retail demand.

However, the dataset contains only around 2.75 years of observations, so annual seasonality needs to be evaluated carefully.

---

### 4. How these findings help in Python

The SQL analysis gives me a starting point for the next stage.

| What I found in SQL | What I'll investigate in Pandas |
|---|---|
| Missing Markdown, CPI and Unemployment | Missing-value treatment |
| Time-based Markdown missingness | Missingness patterns and visualization |
| Negative Markdown values | Distribution and validity |
| Extremely large values | Percentiles, IQR and outliers |
| No duplicate keys | Independent validation |
| Valid relationships | Pandas merges |
| Unequal department coverage | Department-level analysis |
| Different store sizes | Statistical analysis and visualization |
| 143 weeks per store | Weekly sales aggregation |
| 10 holiday weeks | Holiday impact on sales |

Python will also be used for descriptive statistics, correlation, EDA, time-series analysis, feature engineering and forecasting.

### 5. Current status and decisions

The SQL stage was focused on understanding the data, not cleaning it.

- Original staging data remains unchanged.
- No records have been deleted.
- Missing values have not been imputed.
- Negative values have not been replaced.
- Extreme values have not been removed.

All cleaning decisions will be made after investigating the data further in Python.

### 6. What comes next

I'll move to Python and Pandas, starting with the original CSV files rather than exporting the SQL staging tables.

The plan is to independently reproduce the important SQL findings, perform detailed statistical analysis and visualizations, and then prepare the dataset for forecasting.

**My tool division for this project:**

- SQL Server – Database management, data validation, joins and dataset-level analysis.
- Python/Pandas – Data cleaning, statistical analysis, EDA and feature engineering.
- Statsmodels and Scikit-learn – Statistical forecasting and machine-learning models.
- Matplotlib and Seaborn – Visual analysis and model evaluation.