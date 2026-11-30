# 03 – Feature Engineering and Time Series Modelling

## Project Objective

Forecast the next week's total sales for **Walmart Store 20**, using historical weekly sales aggregated across all departments.

- **Target:** Weekly_Sales
- **Store:** 20
- **Forecast horizon:** 1 week
- **Historical period:** 05 February 2010 – 26 October 2012
- **Total observations:** 143 weekly records
- **Forecast date:** 02 November 2012

## 1. Data Preparation

- Filtered the original training dataset for Store 20.
- Converted the `Date` column into datetime format.
- Aggregated department-level sales into total weekly store sales.
- Sorted observations chronologically and applied weekly frequency (`W-FRI`).
- Verified that the resulting series contained 143 observations with no missing weeks.

## 2. Training and Testing Strategy

The dataset was divided chronologically to preserve the time order.

| Dataset | Observations | Period |
|---|---:|---|
| Training | 114 | 05 Feb 2010 – 06 Apr 2012 |
| Testing | 29 | 13 Apr 2012 – 26 Oct 2012 |

An additional validation split was created from the training data for ARIMA parameter selection:

- Optimisation training: 91 observations
- Validation: 23 observations
- Final test: 29 observations

Rolling one-step-ahead forecasting was used for model evaluation. After each prediction, the actual observation was added to the available history before forecasting the next week.

## 3. Time Series Analysis

The following analyses were performed:

- Rolling mean and standard deviation to inspect changes in the series.
- Augmented Dickey-Fuller (ADF) test to assess stationarity.
- ACF and PACF plots to identify potential autoregressive and moving-average orders.
- First-order differencing to examine the differenced series.
- Residual diagnostics using residual plots, ACF, Ljung-Box test and distribution statistics.

**Key observations:**

- The original training series showed evidence of stationarity based on the ADF test.
- The differenced series was also stationary.
- ACF and PACF plots suggested testing small AR and MA orders.
- A possible annual seasonal signal was observed around lag 52, but the limited historical period made seasonal modelling less reliable.

## 4. Forecasting Models Evaluated

Three approaches were initially evaluated:

1. **Naive Forecast:** Used as the baseline model.
2. **ARIMA(1,1,1):** Initial ARIMA model based on the time-series analysis.
3. **SARIMA(1,1,1)(1,0,1,52):** Seasonal ARIMA model to examine possible yearly seasonality.

ARIMA parameter optimisation was then performed using six candidate configurations:

- ARIMA(1,0,1)
- ARIMA(1,1,1)
- ARIMA(2,1,1)
- ARIMA(1,1,2)
- ARIMA(2,1,2)
- ARIMA(2,0,1)

The candidates were compared using validation MAE and RMSE. ARIMA(1,0,1) was selected based on its lower validation RMSE and simpler structure relative to the alternative ARIMA(2,0,1).

## 5. Final Model Evaluation

All models were evaluated on the same 29-observation test period.

| Model | MAE | RMSE |
|---|---:|---:|
| Naive | 111,968.19 | 159,231.00 |
| ARIMA(1,1,1) | 95,227.52 | 123,689.14 |
| SARIMA(1,1,1)(1,0,1,52) | 101,803.62 | 150,814.78 |
| **ARIMA(1,0,1)** | **93,293.20** | **117,391.70** |

**Selected model: ARIMA(1,0,1)**

Compared with the Naive baseline, the selected model achieved:

- **16.68% reduction in MAE**
- **26.28% reduction in RMSE**

The selected model also improved upon the initial ARIMA(1,1,1) model.

## 6. Residual and Forecast Analysis

The selected model's residual diagnostics included:

- Residual distribution and descriptive statistics.
- Residual ACF.
- Ljung-Box test at lags 10 and 20.
- Actual versus predicted sales comparison.

The predictions captured the general sales level but were smoother than actual sales. Sharp increases and decreases were not captured accurately.

The test-period forecast errors also indicated a slight tendency towards overprediction.

## 7. Final One-Week-Ahead Forecast

After evaluation, the selected ARIMA(1,0,1) model was fitted using all 143 available weekly observations.

| Metric | Result |
|---|---|
| Store | 20 |
| Model | ARIMA(1,0,1) |
| Last historical week | 26 October 2012 |
| Forecast week | 02 November 2012 |
| **Predicted weekly sales** | **2,074,422.03** |

This is a point forecast, not an observed sales value.

## 8. Project Conclusion

ARIMA(1,0,1) performed best among the evaluated models on the held-out test period. It outperformed the Naive baseline and the initial ARIMA and SARIMA models.

The model captured the general sales pattern but did not fully capture sharp weekly fluctuations. The seasonal model did not improve performance, potentially due to the limited number of annual cycles available.

The project demonstrates an end-to-end time-series forecasting workflow, from weekly sales aggregation and chronological data splitting to model selection, rolling evaluation, residual diagnostics and one-week-ahead forecasting.

**Scope:** This notebook focuses on Store 20's aggregate weekly sales. It does not forecast individual departments or all Walmart stores.