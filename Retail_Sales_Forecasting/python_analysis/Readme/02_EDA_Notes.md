# 02 — Exploratory Data Analysis (EDA)

## Project: Retail Sales Forecasting & Demand Intelligence

---

# 1. Introduction to EDA

### Objective

Exploratory Data Analysis (EDA) is the process of investigating a dataset to understand its structure, distributions, relationships, patterns and potential data-quality issues.

In this project, EDA was performed to:

- Understand historical sales distributions.
- Identify unusual observations and outliers.
- Investigate store and department performance.
- Understand holiday-related sales behaviour.
- Identify temporal trends and seasonal patterns.
- Examine relationships between external variables and sales.
- Assess the suitability of the data for time-series forecasting.

### Libraries Used

| Library | Purpose |
|---|---|
| Pandas | Data manipulation, grouping, aggregation and analysis |
| NumPy | Numerical operations and calculations |
| Matplotlib | Creating visualizations |
| Seaborn | Statistical visualizations |
| Statsmodels | Statistical time-series analysis and decomposition |

### Important Pandas Functions

| Function | Purpose |
|---|---|
| `head()` | Display initial records |
| `info()` | Inspect data types and non-null counts |
| `describe()` | Generate descriptive statistics |
| `groupby()` | Group records based on categories |
| `agg()` | Apply multiple aggregation functions |
| `merge()` | Combine datasets using common keys |
| `sort_values()` | Sort records by column values |
| `sort_index()` | Sort records by index |
| `corr()` | Calculate correlations |
| `rolling()` | Calculate rolling-window statistics |
| `isnull()` | Identify missing values |
| `reset_index()` | Convert index into columns |
| `unstack()` | Reshape hierarchical indexes into columns |

---

# 2. Sales Distribution Analysis

### Objective

Understand how weekly sales values are distributed and determine whether the distribution is symmetric or skewed.

### Statistical Concepts

**Mean**

The arithmetic average of all observations.

\[
Mean = \frac{\sum x_i}{n}
\]

**Median**

The middle value after sorting the observations. It is less sensitive to extreme values than the mean.

**Standard Deviation**

Measures how spread out observations are around the mean.

**Skewness**

Describes the asymmetry of a distribution.

- Positive skew: Long tail towards higher values.
- Negative skew: Long tail towards lower values.
- Approximately zero skew: Relatively symmetric distribution.

### Python Implementation

```python
plt.figure(figsize=(10, 5))

plt.hist(train_df["Weekly_Sales"], bins=100)

plt.title("Distribution of Weekly Sales")
plt.xlabel("Weekly Sales")
plt.ylabel("Frequency")

plt.show()
```

### Important Functions

- `plt.hist()`: Creates a frequency histogram.
- `bins`: Controls the number of intervals used to group observations.
- `plt.xlabel()` and `plt.ylabel()`: Label the axes.

### Results

| Statistic | Value |
|---|---:|
| Mean | 15,981.26 |
| Median | 7,612.03 |
| Standard deviation | 22,711.18 |
| Minimum | -4,988.94 |
| Maximum | 693,099.36 |

### Observations

- The distribution is positively skewed.
- Mean is considerably greater than median.
- Most department-level weekly sales observations are concentrated at lower values.
- A relatively small number of high-sales observations create a long right tail.

### Practical Application

Distribution analysis helps determine whether data transformations, robust statistics or specialized forecasting approaches may be necessary.

**Important:** These statistics represent individual Store–Department–Week records, not total store-level weekly sales.

---

# 3. Outlier Detection Using the IQR Method

### Objective

Identify unusually high or low sales observations.

### Statistical Concept: Interquartile Range (IQR)

The Interquartile Range measures the spread of the middle 50% of observations.

\[
IQR = Q3 - Q1
\]

Where:

- Q1: 25th percentile.
- Q3: 75th percentile.

Outlier boundaries:

\[
Lower = Q1 - 1.5(IQR)
\]

\[
Upper = Q3 + 1.5(IQR)
\]

Values outside these boundaries are classified as potential outliers.

### Python Implementation

```python
Q1 = train_df["Weekly_Sales"].quantile(0.25)
Q3 = train_df["Weekly_Sales"].quantile(0.75)

IQR = Q3 - Q1

lower_bound = Q1 - 1.5 * IQR
upper_bound = Q3 + 1.5 * IQR

outliers = train_df[
    (train_df["Weekly_Sales"] < lower_bound) |
    (train_df["Weekly_Sales"] > upper_bound)
]
```

### Important Functions

- `quantile()`: Calculates a specified percentile.
- `describe()`: Provides distribution summaries.
- `plt.boxplot()`: Visualizes quartiles, median and potential outliers.

### Results

| Metric | Value |
|---|---:|
| Q1 | 2,079.65 |
| Q3 | 20,205.85 |
| IQR | 18,126.20 |
| Lower bound | -25,109.65 |
| Upper bound | 47,395.16 |
| Upper outliers | 35,521 |
| Lower outliers | 0 |

Approximately 8.43% of records were classified as upper outliers.

### Department-Level Investigation

The global IQR method can be misleading when different departments have different sales scales.

Examples of upper-outlier proportions:

| Department | Outlier percentage |
|---|---:|
| 38 | 67.57% |
| 95 | 65.92% |
| 92 | 63.75% |

### Key Learning

An observation classified as an outlier is not automatically an error.

In retail forecasting, unusual sales may represent genuine promotional activity, holidays or high-demand periods.

**Practical application:** IQR is useful for detecting potential anomalies in numerical datasets, but domain knowledge is needed before removing observations.

---

# 4. Department-Level Analysis

### Objective

Understand differences in sales behaviour across departments.

### Methods Used

- `groupby()`
- `agg()`
- Histograms
- Boxplots

### Python Implementation

```python
department_sales = train_df.groupby("Dept")["Weekly_Sales"].agg(
    ["min", "max", "mean", "median", "std"]
)
```

### Statistical Functions

| Function | Meaning |
|---|---|
| `min()` | Lowest observation |
| `max()` | Highest observation |
| `mean()` | Average |
| `median()` | Middle observation |
| `std()` | Standard deviation |

### Selected Department Results

| Metric | Dept 38 | Dept 95 | Dept 92 |
|---|---:|---:|---:|
| Minimum | 6,199.58 | 11,158.06 | 4,411.43 |
| Maximum | 172,794.20 | 213,042.66 | 293,966.05 |
| Mean | 61,090.62 | 69,824.42 | 75,204.87 |
| Median | 57,336.65 | 60,774.39 | 61,816.77 |
| Standard deviation | 23,966.91 | 38,200.54 | 49,413.73 |

### Observations

- All three selected departments showed right-skewed distributions.
- Department 92 had the highest mean and median.
- Department 92 also had the highest maximum and standard deviation.
- Department sales behaviour varies considerably.

### Practical Application

Department-level analysis helps identify differences in sales scale and variability. This matters when building models for individual departments or deciding whether to aggregate sales across departments.

---

# 5. Holiday vs Non-Holiday Analysis

### Objective

Investigate whether holiday weeks are associated with higher sales.

### Statistical Method: Grouped Descriptive Statistics

We grouped records using the `IsHoliday` column and calculated:

- Count
- Mean
- Median
- Standard deviation

### Python Implementation

```python
holiday_sales = train_df.groupby("IsHoliday")["Weekly_Sales"].agg(
    ["count", "mean", "median", "std"]
)
```

### Results at Department-Record Level

| Metric | Non-holiday | Holiday |
|---|---:|---:|
| Count | 391,909 | 29,661 |
| Mean | 15,901.45 | 17,035.82 |
| Median | 7,589.95 | 7,947.74 |
| Standard deviation | 22,330.75 | 27,222.00 |

Holiday records had approximately 7.13% higher mean sales.

### Corrected Analysis at Weekly Level

For forecasting overall weekly sales, we first aggregated sales across all stores and departments.

```python
weekly_sales_all = (
    train_df.groupby("Date")["Weekly_Sales"]
    .sum()
    .sort_index()
)
```

We then associated each week with its holiday status.

```python
weekly_holiday_status = (
    train_df.groupby("Date")["IsHoliday"].first()
)

weekly_data = pd.DataFrame({
    "Weekly_Sales": weekly_sales_all,
    "IsHoliday": weekly_holiday_status
})

weekly_data.groupby("IsHoliday")["Weekly_Sales"].agg(
    ["count", "mean", "median", "std"]
)
```

### Weekly-Level Results

| Metric | Non-holiday | Holiday |
|---|---:|---:|
| Count | 133 | 10 |
| Mean | 46,856,537.11 | 50,529,955.16 |
| Median | 46,128,514.25 | 47,833,126.05 |
| Standard deviation | 5,083,440.03 | 8,642,457.47 |

### Observations

- Holiday weeks had approximately 7.4% higher average total sales.
- Holiday weeks showed greater variability.
- Only ten holiday observations were available.

### Key Learning

The level of aggregation matters.

The first analysis compared individual department-level records. The second compared total weekly sales. These answer different questions and should not be confused.

**Practical application:** Grouped descriptive statistics help compare different categories, such as holiday vs non-holiday periods, customer segments or product categories.

---

# 6. Store-Type Analysis

### Objective

Understand how sales differ across store types A, B and C.

### Method: Dataset Merging

The sales dataset contains Store identifiers, while the Stores dataset contains store type and size information.

We combined them using `merge()`.

```python
sales_store_df = train_df.merge(
    stores_df,
    on="Store",
    how="left"
)
```

### Important Concept: Database Join in Pandas

`merge()` performs a relational join between DataFrames.

Common join types:

- Inner join: Keeps matching records.
- Left join: Keeps all records from the left DataFrame.
- Right join: Keeps all records from the right DataFrame.
- Outer join: Keeps all records from both DataFrames.

We used a left join to retain all training records.

### Results

| Store Type | Mean sales | Median sales | Standard deviation |
|---|---:|---:|---:|
| A | 20,099.57 | 10,105.17 | 26,423.46 |
| B | 12,237.08 | 6,187.87 | 17,203.67 |
| C | 9,519.53 | 1,149.67 | 15,985.35 |

### Observations

- Type A had the highest mean and median.
- Type C had the lowest median.
- Type B had the highest maximum sales observation.
- Type C had the highest percentage of IQR-classified outliers.

These statistics represent department-level sales records grouped by store type, not total store-level sales.

### Visualization: Boxplot

A boxplot displays:

- Median.
- First and third quartiles.
- Interquartile range.
- Potential outliers.

It is useful for comparing the distribution and spread of numerical data across categories.

---

# 7. Store Performance Analysis

### Objective

Identify stores with the highest and lowest cumulative sales.

### Method: Grouping and Aggregation

```python
store_performance = sales_store_df.groupby(
    ["Store", "Type", "Size"]
)["Weekly_Sales"].sum().reset_index()
```

### Important Functions

- `groupby()`: Groups sales by store, type and size.
- `sum()`: Calculates cumulative sales.
- `reset_index()`: Converts grouped index levels back into columns.
- `sort_values()`: Sorts stores by total sales.

### Results

**Top-performing stores by cumulative sales**

| Store | Sales (approx.) |
|---|---:|
| 20 | 301.40M |
| 4 | 299.54M |
| 14 | 289.00M |
| 13 | 286.52M |
| 2 | 275.38M |

**Lowest-performing stores**

| Store | Sales (approx.) |
|---|---:|
| 33 | 37.16M |
| 44 | 43.29M |
| 5 | 45.48M |
| 36 | 53.41M |
| 38 | 55.16M |

### Important Distinction

Cumulative sales are calculated across the complete observation period.

They are useful for ranking stores but are not the same as weekly sales and should not be used directly as the time-series forecasting target.

---

# 8. Correlation Analysis: Store Size vs Sales

### Objective

Investigate whether larger stores tend to generate higher cumulative sales.

### Statistical Method: Pearson Correlation Coefficient

Pearson correlation measures the strength and direction of a linear relationship between two numerical variables.

Formula:

\[
r =
\frac{\operatorname{Cov}(X,Y)}
{\sigma_X \sigma_Y}
\]

Where:

- \(X\): First numerical variable.
- \(Y\): Second numerical variable.
- Cov: Covariance.
- \(\sigma\): Standard deviation.

The correlation coefficient ranges from -1 to +1.

| Correlation | Interpretation |
|---|---|
| +1 | Perfect positive linear relationship |
| +0.7 to +1 | Strong positive relationship |
| Around +0.5 | Moderate positive relationship |
| Around 0 | Weak or no linear relationship |
| Around -0.5 | Moderate negative relationship |
| -0.7 to -1 | Strong negative relationship |
| -1 | Perfect negative linear relationship |

These ranges are general descriptive guidelines, not universal statistical thresholds.

### Python Implementation

```python
store_performance[
    ["Size", "Weekly_Sales"]
].corr(method="pearson")
```

### Result

\[
r = 0.846161
\]

This indicates a strong positive linear relationship between store size and cumulative sales across the 45 stores.

### Correlation by Store Type

```python
type_correlation = store_performance.groupby("Type").apply(
    lambda group: group["Size"].corr(group["Weekly_Sales"])
)
```

| Store Type | Pearson correlation |
|---|---:|
| A | 0.811346 |
| B | 0.549102 |
| C | 0.103195 |

### Observations

- Type A showed a strong positive relationship.
- Type B showed a moderate positive relationship.
- Type C showed a very weak positive relationship.
- Type C contains only six stores, making its result less reliable.

### Important Concept: Correlation Does Not Imply Causation

A strong correlation does not prove that one variable causes the other.

Store type, location, customer demand and other factors may influence both store size and sales.

### Practical Application

Pearson correlation is useful for:

- Initial feature relationship analysis.
- Identifying highly correlated numerical variables.
- Detecting potential multicollinearity.
- Understanding linear associations.

It does not measure every type of relationship. A nonlinear relationship can exist even when Pearson correlation is close to zero.

---

# 9. Time-Series Analysis: Overall Weekly Sales

### Objective

Understand how total sales change over time.

### Method: Time-Based Aggregation

```python
train_df["Date"] = pd.to_datetime(train_df["Date"])

weekly_sales_all = (
    train_df.groupby("Date")["Weekly_Sales"]
    .sum()
    .sort_index()
)
```

### Important Concepts

**Time Series**

A sequence of observations recorded over time in chronological order.

**Trend**

Long-term upward or downward movement.

**Seasonality**

A pattern that repeats at regular intervals.

**Noise**

Random fluctuations that cannot be explained by the identified trend or seasonal pattern.

### Visualization

```python
plt.figure(figsize=(14, 5))

plt.plot(weekly_sales_all.index, weekly_sales_all.values)

plt.title("Total Weekly Sales Across All Stores")
plt.xlabel("Date")
plt.ylabel("Weekly Sales")

plt.grid(True)
plt.show()
```

### Observations

- Weekly sales fluctuate considerably.
- Noticeable increases occur toward the end of the year.
- Sales decline around the beginning of the following year.
- The pattern appears across multiple years.

These observations suggest annual seasonality.

---

# 10. Monthly Seasonality Analysis

### Objective

Identify which calendar months generally experience higher or lower sales.

### Statistical Method: Grouped Monthly Mean

```python
monthly_sales = weekly_sales_all.groupby(
    weekly_sales_all.index.month
).mean()
```

This groups weekly observations by calendar month and calculates the average total weekly sales for each month.

### Why Use the Mean?

It allows comparison of the typical weekly sales level across different months.

### Results

| Month | Average weekly sales |
|---|---:|
| January | 41.57M |
| February | 47.39M |
| March | 45.60M |
| April | 46.20M |
| May | 46.43M |
| June | 47.89M |
| July | 46.43M |
| August | 47.16M |
| September | 44.52M |
| October | 44.98M |
| November | 51.63M |
| December | 57.68M |

### Observations

- December had the highest average weekly sales.
- November had the second-highest average.
- January had the lowest average.
- December's average was approximately 38.7% higher than January's.

### Year-by-Year Verification

To check whether the pattern repeats across years:

```python
yearly_monthly_sales = (
    weekly_sales_all
    .groupby([
        weekly_sales_all.index.year,
        weekly_sales_all.index.month
    ])
    .mean()
    .unstack()
)
```

### Findings

December average weekly sales:

| Year | December sales |
|---|---:|
| 2010 | 57.75M |
| 2011 | 57.62M |
| 2012 | Not available |

The December sales increase appeared in both 2010 and 2011.

### Important Limitation

The dataset contains incomplete calendar years:

- 2010 starts in February.
- 2012 ends in October.

Therefore, monthly observations are not equally represented across years.

Christmas, New Year, Thanksgiving, Black Friday and promotional activity are possible explanations for the year-end increases. The data alone does not establish the exact cause.

---

# 11. Year-over-Year Analysis

### Objective

Understand whether average sales are increasing or decreasing across the available years.

### Python Implementation

```python
yearly_sales = weekly_sales_all.groupby(
    weekly_sales_all.index.year
).agg(["mean", "median", "min", "max", "count"])
```

### Statistical Methods

- Mean: Average weekly sales per year.
- Median: Middle weekly sales value per year.
- Minimum: Lowest weekly sales value.
- Maximum: Highest weekly sales value.
- Count: Number of weekly observations.

### Results

| Year | Mean weekly sales | Median weekly sales | Count |
|---|---:|---:|---:|
| 2010 | 47.69M | 46.18M | 48 |
| 2011 | 47.08M | 45.96M | 52 |
| 2012 | 46.51M | 46.82M | 43 |

### Observations

- Mean weekly sales declined slightly from 2010 to 2012.
- The 2012 median was slightly higher than the earlier years.
- 2012 contains only 43 observations because the dataset ends in October.

The available data does not establish a reliable long-term trend because the observation period is relatively short.

---

# 12. Individual Store Time-Series Analysis

### Objective

Our actual forecasting objective is to predict the total weekly sales of one selected store.

Store 20 was selected because it had the highest cumulative sales in the store performance analysis.

### Aggregation

```python
store_id = 20

store_df = train_df[
    train_df["Store"] == store_id
]

store_weekly_sales = (
    store_df.groupby("Date")["Weekly_Sales"]
    .sum()
    .sort_index()
)
```

### Why Aggregate by Store and Date?

Each original training record represents a combination of Store, Department and Date.

For store-level forecasting, we need to combine all department sales belonging to the same store and week.

The resulting series contains:

- Store: 20.
- Weekly observations: 143.
- Target: Total weekly sales across all departments.

### Observations

- Store 20 exhibits substantial weekly fluctuations.
- Year-end sales peaks are visible.
- Its broad sales behaviour resembles the overall Walmart sales trend.

---

# 13. Time-Series Decomposition

### Objective

Separate observed sales into underlying trend, seasonal behaviour and residual fluctuations.

### Statistical Concept: Additive Decomposition

The additive decomposition model is:

\[
Y_t = T_t + S_t + R_t
\]

Where:

- \(Y_t\): Observed sales.
- \(T_t\): Trend component.
- \(S_t\): Seasonal component.
- \(R_t\): Residual component.

**Trend:** Long-term movement in the series.

**Seasonality:** Repeating pattern at a fixed interval.

**Residual:** Remaining variation after removing the estimated trend and seasonal components.

### Python Implementation

```python
from statsmodels.tsa.seasonal import seasonal_decompose

decomposition = seasonal_decompose(
    store_weekly_sales,
    model="additive",
    period=52
)

decomposition.plot()
plt.show()
```

### Why Statsmodels?

`statsmodels` provides statistical modelling and time-series analysis methods.

`seasonal_decompose()` estimates trend, seasonal and residual components from a time series.

### Why Period = 52?

Our observations are weekly.

There are approximately 52 weeks in a year, so period 52 investigates annual seasonality.

### Results

**Trend**
- Declined during much of 2010 and 2011.
- Became relatively stable around mid-2011.
- Showed gradual recovery toward early 2012.

**Seasonality**
- Large positive peaks appeared approximately one year apart.
- The pattern supports annual seasonality.

**Residual**
- Most values remained relatively close to zero.
- Some substantial positive and negative fluctuations remained.

### Important Limitation

Only 143 observations are available, representing approximately 2.75 annual cycles.

The estimated seasonal pattern should therefore be interpreted cautiously.

### Practical Application

Time-series decomposition helps understand which parts of the observed behaviour may be explained by trend and seasonality.

It is useful before selecting forecasting models such as ARIMA, SARIMA and SARIMAX.

---

# 14. External Feature Relationship Analysis

### Objective

Investigate whether external variables are associated with Store 20's weekly sales.

Features investigated:

- Temperature
- Fuel_Price
- CPI
- Unemployment

Markdown variables were excluded from this initial correlation analysis because of their substantial missingness.

### Method: Dataset Merging

```python
store_features = features_df[
    features_df["Store"] == store_id
].copy()

store_features["Date"] = pd.to_datetime(
    store_features["Date"]
)

store_analysis = (
    store_weekly_sales.rename("Weekly_Sales")
    .reset_index()
    .merge(
        store_features,
        on="Date",
        how="left"
    )
)
```

### Why Merge?

The training dataset contains sales, while the features dataset contains external variables.

Merging on Date combines the sales target with the corresponding weekly external features for Store 20.

The resulting dataset contained 143 rows and 13 columns.

### Statistical Method: Pearson Correlation

```python
correlation = store_analysis[
    [
        "Weekly_Sales",
        "Temperature",
        "Fuel_Price",
        "CPI",
        "Unemployment"
    ]
].corr(method="pearson")
```

### Results

| Feature | Correlation with sales |
|---|---:|
| Temperature | -0.433 |
| Fuel_Price | -0.185 |
| CPI | -0.115 |
| Unemployment | +0.132 |

### Interpretation

- Temperature showed a moderate negative linear relationship with sales.
- Fuel_Price showed a weak negative relationship.
- CPI showed a very weak negative relationship.
- Unemployment showed a very weak positive relationship.

These are associations, not causal relationships.

---

# 15. Multicollinearity

### Objective

Identify whether independent numerical features are strongly correlated with each other.

### Statistical Concept

Multicollinearity occurs when two or more independent variables have strong linear relationships.

It can make coefficient estimates unstable and difficult to interpret in regression models.

### Results

| Feature pair | Pearson correlation |
|---|---:|
| Fuel_Price – CPI | +0.904 |
| Fuel_Price – Unemployment | -0.840 |
| CPI – Unemployment | -0.961 |

### Observations

The three external economic variables show strong correlations with one another.

This may create multicollinearity concerns in linear regression models.

However, correlated variables should not automatically be removed. Their predictive contribution should be evaluated using chronological validation.

### Practical Application

Correlation matrices are useful for initial multicollinearity screening.

A more formal diagnostic for regression models is the Variance Inflation Factor (VIF).

VIF was not calculated in this project during EDA.

---

# 16. Missing-Value Analysis for Store 20

### Objective

Understand missing data in the selected store's external features.

### Python Implementation

```python
missing_summary = pd.DataFrame({
    "Missing_Count": store_analysis.isnull().sum(),
    "Missing_Percentage": (
        store_analysis.isnull().mean() * 100
    )
})
```

### Statistical Method: Missing Percentage

\[
Missing\ Percentage =
\frac{Missing\ Values}{Total\ Observations}
\times 100
\]

### Results

| Feature | Missing count | Missing percentage |
|---|---:|---:|
| MarkDown1 | 92 | 64.34% |
| MarkDown2 | 107 | 74.83% |
| MarkDown3 | 96 | 67.13% |
| MarkDown4 | 92 | 64.34% |
| MarkDown5 | 92 | 64.34% |
| Temperature | 0 | 0% |
| Fuel_Price | 0 | 0% |
| CPI | 0 | 0% |
| Unemployment | 0 | 0% |

### Observations

The five Markdown variables have substantial missingness for Store 20.

The missing values were not automatically replaced with zero because missing data does not necessarily mean that the actual value was zero.

The earlier descriptive analysis also established that Markdown availability varies by year.

### Practical Application

Missing-value analysis helps determine whether features require:

- Removal.
- Imputation.
- Missing-value indicators.
- Separate treatment based on data availability.

The correct strategy depends on the reason for missingness and the forecasting setup.

---

# 17. Stationarity Analysis

### Objective

Investigate whether the statistical behaviour of Store 20's weekly sales is sufficiently stable for traditional time-series modelling.

### Statistical Concept: Stationarity

A weakly stationary time series has:

1. Constant mean over time.
2. Constant variance over time.
3. Autocovariance that depends on the lag between observations rather than the absolute time.

Stationarity is important in traditional ARIMA modelling.

### 17.1 Rolling Statistics

A rolling statistic calculates a value over a moving window of observations.

We used a 12-week rolling window.

```python
rolling_mean = store_weekly_sales.rolling(
    window=12
).mean()

rolling_std = store_weekly_sales.rolling(
    window=12
).std()
```

### Why Rolling Mean?

The rolling mean estimates the local average sales level over the preceding 12 weeks.

It helps identify changes in the local mean.

### Why Rolling Standard Deviation?

Rolling standard deviation measures local sales variability.

It helps identify periods of unusually high or low volatility.

### Observations

- The rolling mean changed over time.
- It increased around major year-end sales spikes.
- The rolling standard deviation increased during high-volatility periods.
- Visual inspection suggested changing local behaviour.

However, rolling statistics are exploratory indicators and do not independently establish stationarity.

---

# 18. Augmented Dickey-Fuller (ADF) Test

### Objective

Statistically test whether the time series contains a unit root.

### Statistical Concept

The Augmented Dickey-Fuller test is a statistical hypothesis test commonly used to assess whether a time series has a unit root.

A unit root is associated with non-stationarity.

### Hypotheses

**Null hypothesis (H0):**

The series has a unit root and is non-stationary.

**Alternative hypothesis (H1):**

The series does not have a unit root.

### Python Implementation

```python
from statsmodels.tsa.stattools import adfuller

adf_result = adfuller(store_weekly_sales)

print("ADF Statistic:", adf_result[0])
print("p-value:", adf_result[1])
print("Critical Values:", adf_result[4])
```

### Important Function

`adfuller()` performs the Augmented Dickey-Fuller test.

It returns:

- ADF test statistic.
- p-value.
- Number of lags used.
- Number of observations.
- Information criterion.
- Critical values.

### Results

| Metric | Result |
|---|---:|
| ADF Statistic | -5.2007 |
| p-value | 0.000008763 |
| 1% critical value | -3.4786 |
| 5% critical value | -2.8827 |
| 10% critical value | -2.5781 |

### Decision Rule

If p-value < 0.05:

Reject H0.

If p-value >= 0.05:

Fail to reject H0.

### Conclusion

The p-value is much smaller than 0.05.

The ADF statistic is also lower than the 1% critical value.

Therefore, we reject the null hypothesis.

There is strong statistical evidence against a unit root in Store 20's weekly sales series.

### Important Distinction

The ADF test does not prove that every statistical property of the series is stable.

It does not independently test whether annual seasonality is absent.

A series can show seasonal behaviour and unusual spikes while still rejecting the unit-root hypothesis.

We should investigate seasonal structure separately during forecasting.

---

# 19. Overall EDA Findings

| Area | Key finding |
|---|---|
| Sales distribution | Positively skewed |
| Outlier analysis | 8.43% global upper outliers |
| Department analysis | Different sales scales and variability |
| Holiday analysis | Holiday weeks had higher average total sales |
| Store-type analysis | Type A had the highest average and median |
| Store size | Strong positive correlation with cumulative sales |
| Monthly seasonality | November and December had higher average sales |
| Year-over-year | Slight decline in mean weekly sales |
| Store 20 | Similar year-end sales peaks to overall Walmart |
| Decomposition | Strong annual seasonal pattern visible |
| External features | Temperature had the strongest observed sales correlation |
| Missing values | Markdown variables had substantial missingness |
| Stationarity | ADF test rejected the unit-root null hypothesis |

---

# 20. Limitations of the Analysis

1. The training dataset contains only 143 weekly observations.
2. There are fewer than three complete annual cycles.
3. Only ten holiday weeks are available.
4. Markdown features have substantial missingness.
5. Correlation does not prove causation or predictive usefulness.
6. Decomposition estimates are based on limited annual cycles.
7. ADF results do not independently establish that seasonal and variance properties are stable.
8. Store size and sales relationships may be influenced by store type and other factors.

---

# 21. Conclusion and Next Stage

EDA established that Store 20's weekly sales contain substantial fluctuations and a visible annual seasonal pattern.

The ADF test rejected the unit-root null hypothesis, while decomposition identified repeating seasonal behaviour.

The external variables show different degrees of association with sales, and Markdown variables require careful missing-data treatment.

The next stage is **Feature Engineering**, followed by:

1. Calendar feature creation.
2. Lag feature generation.
3. Rolling statistical features.
4. Holiday feature preparation.
5. Chronological train/test splitting.
6. Baseline forecasting.
7. Statistical forecasting models.
8. Machine-learning model comparison.
9. Model evaluation and residual diagnostics.

The final objective is to build a forecasting model that generalizes to unseen future weeks, not merely one that fits historical observations.