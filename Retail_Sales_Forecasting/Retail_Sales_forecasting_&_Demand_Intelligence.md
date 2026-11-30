# Retail Sales Forecasting & Demand Intelligence

## 1. Project Introduction

Retail businesses need to understand how customer demand changes over time to make better decisions about inventory, stock replenishment, promotions and operational planning.

This project explores historical Walmart retail sales data to identify sales patterns, investigate factors influencing weekly sales and develop a time-series forecasting model.

The project follows an end-to-end data analysis and forecasting workflow using **SQL Server and Python**. SQL Server is used for data preparation, validation and relational analysis, while Python is used for exploratory data analysis, feature preparation, statistical analysis and forecasting.

The forecasting task focuses on predicting the next week's total sales for a selected Walmart store using its historical weekly sales.

## 2. Real-World Business Problem

Retail stores experience fluctuations in demand due to seasonal trends, holidays, promotions and other external factors.

Without reliable demand estimates, businesses may face:

- **Overstocking:** Excess inventory increases storage costs and the risk of unsold products.
- **Understocking:** Insufficient inventory can result in lost sales and dissatisfied customers.
- **Poor replenishment planning:** Uncertain demand makes it difficult to plan inventory requirements.
- **Inefficient operational planning:** Staffing, stock allocation and promotional decisions become harder without demand insights.

### Problem addressed

Can historical weekly sales data be used to understand sales behaviour and forecast the next week's total sales for a retail store?

This project investigates that problem using Walmart's historical sales records and statistical time-series forecasting techniques.

## 3. Project Objectives

- Analyse and validate large-scale retail sales data using SQL Server.
- Identify sales patterns across stores, departments, holidays and time periods.
- Investigate relationships between sales, store characteristics and external economic features.
- Examine the time-series properties of weekly store sales.
- Develop and compare statistical forecasting models.
- Evaluate forecasting performance using chronological validation and test data.
- Generate a one-week-ahead sales forecast.

## 4. Dataset Overview

**Dataset:** Walmart Recruiting – Store Sales Forecasting

The dataset contains historical Walmart sales and supporting information across multiple stores and departments.

| Dataset | Records | Description |
|---|---:|---|
| Train | 421,570 | Historical weekly sales by store and department |
| Features | 8,190 | Weekly external features, including temperature, fuel price, markdowns, CPI and unemployment |
| Stores | 45 | Store-level information, including type and size |

### Forecasting scope

| Parameter | Description |
|---|---|
| Selected store | Store 20 |
| Target variable | Weekly_Sales |
| Forecast target | Total weekly sales across all departments |
| Historical observations | 143 weeks |
| Historical period | February 2010 – October 2012 |
| Forecast horizon | One week ahead |

The project uses the training dataset for the selected forecasting task. The competition test dataset is not used because the chosen target is based on historical actual sales for Store 20.

**Dataset availability:** The original Walmart dataset is not included in this repository. It is externally sourced from Kaggle and has not been redistributed here. Users must obtain the dataset separately and update the file paths in `config/config.json` before running the notebooks or SQL scripts.

## 5. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data analysis and forecasting |
| SQL Server | Data storage, querying and validation |
| SSMS | Database management and SQL execution |
| Pandas | Data manipulation and aggregation |
| NumPy | Numerical operations |
| Matplotlib | Data visualisation |
| Seaborn | Statistical visualisation |
| Statsmodels | Time-series analysis and forecasting |
| Jupyter Notebook | Interactive analysis and documentation |
| JSON | Centralised project configuration |

## 6. Techniques and Methodologies

### SQL Data Processing

- Relational table creation and data import.
- Data quality checks and missing-value investigation.
- Duplicate and key validation.
- Referential integrity checks across datasets.
- Aggregations and grouped sales analysis.
- Analysis of store, department and external feature information.

### Exploratory Data Analysis

- Descriptive statistics and distribution analysis.
- IQR-based outlier detection.
- Holiday versus non-holiday sales comparison.
- Store type and store size analysis.
- Weekly and monthly sales trend analysis.
- Correlation analysis.
- Seasonal decomposition.
- Rolling statistics and Augmented Dickey-Fuller (ADF) stationarity testing.

### Time-Series Forecasting

The following models were evaluated:

1. **Naive Forecast:** Baseline forecasting approach.
2. **ARIMA:** Autoregressive Integrated Moving Average.
3. **SARIMA:** Seasonal Autoregressive Integrated Moving Average.

ARIMA parameter candidates were compared using a separate validation period. Rolling one-step-ahead evaluation was used to assess forecasting performance.

### Model Evaluation

- Mean Absolute Error (MAE)
- Root Mean Squared Error (RMSE)
- Residual analysis
- Residual autocorrelation
- Ljung-Box test
- Actual versus predicted sales comparison

## 7. Project Workflow

The project is organised into two main analytical stages.

**Stage 1 – SQL Server**

1. Create the project database and staging tables.
2. Import the original Walmart datasets.
3. Validate records, keys, missing values and relationships.
4. Perform sales aggregations and exploratory SQL analysis.

**Stage 2 – Python**

1. Understand the datasets and investigate data quality.
2. Perform exploratory data analysis and visualisation.
3. Aggregate Store 20 sales into a weekly time series.
4. Perform stationarity and autocorrelation analysis.
5. Develop baseline, ARIMA and SARIMA models.
6. Optimise ARIMA parameters using validation data.
7. Evaluate models on the final test period.
8. Generate the next-week sales forecast.

## 8. Forecasting Results

The models were evaluated on the same chronological test period containing 29 weekly observations.

| Model | MAE | RMSE |
|---|---:|---:|
| Naive | 111,968.19 | 159,231.00 |
| ARIMA(1,1,1) | 95,227.52 | 123,689.14 |
| SARIMA(1,1,1)(1,0,1,52) | 101,803.62 | 150,814.78 |
| **ARIMA(1,0,1)** | **93,293.20** | **117,391.70** |

### Selected Model: ARIMA(1,0,1)

Compared with the Naive baseline, the selected model achieved:

- **16.68% reduction in MAE**
- **26.28% reduction in RMSE**

The selected model performed best among the evaluated models on the held-out test period.

### Final Forecast

After evaluation, the selected ARIMA(1,0,1) model was fitted using all 143 historical weekly observations.

| Parameter | Result |
|---|---|
| Store | 20 |
| Forecast date | 02 November 2012 |
| Forecast horizon | 1 week |
| Predicted weekly sales | **2,074,422.03** |

This is a historical point forecast generated from the dataset, not a live Walmart sales prediction.

## 9. Repository Structure

```text
Retail_Sales_Forecasting/
│
├── config/
│   └── config.json
│
├── python_analysis/
│   ├── notebooks/
│   │   ├── 01_data_understanding.ipynb
│   │   ├── 02_EDA.ipynb
│   │   └── 03_Feature_Engineering_and_Modelling.ipynb
│   │
│   └── readme/
│       ├── 01_Descriptive_Analysis_Notes.md
│       ├── 02_EDA_Notes.md
│       └── 03_Feature_Engineering_and_Modelling_Notes.md
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_Table_Creation.sql
│   ├── 03_Data_Analysis.sql
│   │
│   └── Readme_SQL/
│       └── Readme_SQL_Analysis.md
│
└── Readme(Retail_Sales_Forecasting).md
```

**Note:** The `data/` directory is excluded from the GitHub repository because it contains the externally sourced Walmart dataset.

## 10. Limitations and Future Improvements

- The forecasting analysis focuses on one selected store rather than all Walmart stores.
- Only 143 weekly observations were available for the selected store.
- The seasonal model was limited by the relatively small number of annual cycles.
- The selected ARIMA model captures the general sales level but does not accurately capture every sharp sales fluctuation.
- The final forecast is a point estimate; prediction intervals were not calculated.
- External features and promotional variables were investigated during EDA but were not incorporated into the final ARIMA forecasting model.

Potential extensions include:

- Evaluating forecasting models across multiple stores.
- Incorporating external features and promotional information.
- Exploring machine-learning forecasting approaches.
- Comparing forecasts across different forecast horizons.

## 11. Conclusion

This project demonstrates a practical retail sales forecasting workflow combining SQL-based data processing, Python-based exploratory analysis and statistical time-series modelling.

Through data validation, sales pattern analysis, model comparison and chronological evaluation, ARIMA(1,0,1) achieved better test performance than the Naive baseline and the other evaluated models.

The project provides a foundation for understanding historical retail demand and using forecasting techniques to support inventory and operational planning decisions.