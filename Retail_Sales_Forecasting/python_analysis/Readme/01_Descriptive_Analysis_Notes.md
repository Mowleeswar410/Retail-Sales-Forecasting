# 01 — Descriptive Analysis

## Project: Retail Sales Forecasting & Demand Intelligence

### 1. Objective

The objective of this notebook is to understand the Walmart Store Sales Forecasting dataset before performing exploratory data analysis (EDA) and developing forecasting models.

The analysis focuses on:
- Understanding dataset structure and dimensions.
- Identifying data types and column meanings.
- Examining missing values.
- Understanding relationships between the three datasets.
- Identifying data-quality issues.
- Establishing the foundation for subsequent analysis.

### 2. Dataset Overview

The project uses three datasets from the Walmart Recruiting – Store Sales Forecasting competition.

| Dataset | Rows | Columns | Description |
|---|---:|---:|---|
| Train | 421,570 | 5 | Historical department-level weekly sales |
| Features | 8,190 | 12 | Weekly external features, including weather, economic indicators and Markdown information |
| Stores | 45 | 3 | Store information, including type and size |

### 3. Dataset Structure

**Train dataset**

- Store: Store identifier.
- Dept: Department identifier.
- Date: Weekly sales date.
- Weekly_Sales: Weekly department-level sales.
- IsHoliday: Indicates whether the week is a holiday week.

**Features dataset**

Contains:
- Store and Date identifiers.
- Temperature.
- Fuel_Price.
- MarkDown1–MarkDown5.
- CPI.
- Unemployment.
- IsHoliday.

**Stores dataset**

Contains:
- Store identifier.
- Store Type (A, B or C).
- Store Size.

### 4. Data Types and Initial Inspection

Used Pandas methods such as:

- `head()` to inspect initial records.
- `shape` to understand dataset dimensions.
- `info()` to inspect column types and non-null counts.
- `describe()` to examine numerical distributions.
- `isnull().sum()` to identify missing values.

The Date columns were converted into datetime format for time-based analysis.

### 5. Missing-Value Analysis

**Train dataset**

No missing values were identified.

**Features dataset**

| Column | Missing values |
|---|---:|
| MarkDown1 | 4,158 |
| MarkDown2 | 5,269 |
| MarkDown3 | 4,577 |
| MarkDown4 | 4,726 |
| MarkDown5 | 4,140 |
| CPI | 585 |
| Unemployment | 585 |

**Stores dataset**

No missing values were identified.

### 6. Markdown Missing-Value Investigation

Further analysis revealed:

- All five Markdown columns were simultaneously missing in 4,140 records.
- In 2010, all Markdown values were missing.
- In 2011, Markdown values were partially available.
- In 2012 and 2013, Markdown values were available across all feature records.
- Negative Markdown values were identified:
  - MarkDown1: 4
  - MarkDown2: 25
  - MarkDown3: 13
  - MarkDown4: 0
  - MarkDown5: 2
- Eighteen records contained Markdown values greater than 100,000.

These observations require consideration before using Markdown variables in forecasting.

No missing-value replacement or outlier removal was performed during this investigation.

### 7. CPI and Unemployment Missing Values

CPI and Unemployment had 585 missing values each.

Both variables were simultaneously missing in the same 585 records, all belonging to 2013.

### 8. Date Coverage

**Train dataset**

- Start date: 2010-02-05
- End date: 2012-10-26
- Distinct weekly dates: 143

**Features dataset**

- Start date: 2010-02-05
- End date: 2013-07-26
- Distinct weekly dates: 182

The training dataset covers approximately 2.75 years of weekly observations.

### 9. Duplicate and Relationship Checks

Investigated the following candidate keys:

| Dataset | Candidate key | Result |
|---|---|---|
| Train | Store + Dept + Date | No duplicates |
| Features | Store + Date | No duplicates |
| Stores | Store | No duplicates |

Relationship checks confirmed:

- Every store in Train exists in Stores.
- Every Train record has a corresponding Store + Date record in Features.
- No IsHoliday mismatches were found between Train and Features.

### 10. Store and Department Structure

- Total stores: 45.
- Total unique department identifiers: 81.
- Store types:
  - Type A: 22 stores.
  - Type B: 17 stores.
  - Type C: 6 stores.
- Every store has 143 distinct weekly dates.
- Not every store contains all 81 departments.

### 11. Additional Data Observations

- Holiday weeks: 10 distinct dates.
- Non-holiday weeks: 133 distinct dates.
- Store sizes range from 34,875 to 219,622.
- Average store size: approximately 130,287.6.

### 12. Outcome

The initial dataset investigation established that:

1. The training dataset contains complete historical weekly sales records.
2. The three datasets have consistent store and date relationships.
3. Markdown variables contain substantial structured missingness.
4. CPI and Unemployment have missing values in the 2013 feature records.
5. The training data contains 143 weekly observations per store.
6. The dataset is suitable for further exploratory analysis and forecasting preparation, subject to appropriate handling of its data-quality limitations.

### 13. Next Stage

Proceed to `02_EDA.ipynb` for distribution analysis, visual exploration, seasonal behaviour, store-level comparisons and forecasting-readiness investigation.