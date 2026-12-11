# tsRollSelect

## Overview

`tsRollSelect` is an R package for automatic time series
forecasting model selection using rolling-origin backtesting.

The package compares four forecasting models:

- Exponential Smoothing (ETS)
- Autoregressive Integrated Moving Average (ARIMA)
- Random Forest
- XGBoost

All candidate models are evaluated using consistent training
windows and forecast horizons. Models are ranked by RMSE or
MAE. The selected model is then fitted to the complete time
series to generate future point forecasts.

## Comparison with Existing Packages

Existing R packages such as
[forecast](https://pkg.robjhyndman.com/forecast/),
[modeltime](https://business-science.github.io/modeltime/),
[TSstudio](https://ramikrispin.github.io/TSstudio/), and
[foresightr](https://cran.r-project.org/package=foresightr)
provide tools for time series forecasting, model evaluation,
and model selection.

Rather than introducing new forecasting algorithms,
`tsRollSelect` focuses on integrating traditional statistical
models and machine learning models into a simple and
consistent evaluation workflow.

Users can compare ETS, ARIMA, Random Forest, and XGBoost
through a single function without manually implementing
rolling backtesting, lag feature construction, recursive
forecasting, or model selection.

The package is designed for users who want a straightforward
approach to forecasting a single time series without
setting up a more complex forecasting workflow.

## Installation

Install the package directly from GitHub:

```r
install.packages("remotes")

remotes::install_github(
  "pengyuwang0828/tsRollSelect"
)
```

Load the package:

```r
library(tsRollSelect)
```

## Quick Start

The following example uses the built-in `AirPassengers`
dataset, which contains monthly airline passenger counts.

```r
result <- select_forecaster(
  AirPassengers,
  h = 2,
  n_origins = 5,
  seed = 123
)

result$best_model
result$scores
result$forecast
```

The main outputs include:

| Output | Description |
|---|---|
| `best_model` | Selected forecasting model |
| `scores` | RMSE, MAE, and evaluation status for each model |
| `forecast` | Future point forecasts |
| `backtest` | Detailed predictions and actual values from backtesting |

## Usage Notes

A numeric vector can be used for a nonseasonal time series.
For seasonal data, supply an R `ts` object with the appropriate
frequency, such as `frequency = 12` for monthly observations
with annual seasonality.

The input series must be sufficiently long, regularly spaced,
and free of missing or infinite values.

By default, model evaluation includes every forecast step
from 1 to `h`. For example, when `h = 2`, both forecast steps
contribute to model selection.

To evaluate only the second forecast step, use:

```r
result <- select_forecaster(
  AirPassengers,
  h = 2,
  score_horizons = 2
)
```

Any model failure is reported in the score table.

For detailed function documentation, use:

```r
?select_forecaster
```

## Limitations

- The package supports one univariate time series at a time.
- Observations must be regularly spaced and complete.
- Only point forecasts are provided.
- Machine learning models use fixed hyperparameter settings.
- The selected model is the best-performing candidate under
  the specified backtesting settings, but it is not guaranteed
  to perform best on unseen future data.
- An independent holdout period is recommended when evaluating
  the performance of the entire model selection procedure.
