
# tsRollSelect

## Overview

`tsRollSelect` is an R package for automatic time series
forecasting model selection using rolling-origin backtesting.

The package compares four forecasting models:

- Exponential Smoothing (ETS)
- Autoregressive Integrated Moving Average (ARIMA)
- Random Forest
- XGBoost

All candidate models are evaluated using the same
expanding-window backtesting framework. The best-performing
model is selected based on RMSE or MAE and refitted using
the full time series to generate future point forecasts.

## Comparison with Existing Packages

Existing R packages such as
[forecast](https://pkg.robjhyndman.com/forecast/),
[modeltime](https://business-science.github.io/modeltime/),
[TSstudio](https://ramikrispin.github.io/TSstudio/), and
[foresightr](https://cran.r-project.org/package=foresightr)
provide tools for time series forecasting, model evaluation,
and model selection.

Rather than introducing new forecasting algorithms,
`tsRollSelect` integrates traditional statistical models
and machine learning models into a simple and consistent
evaluation workflow.

Users can compare ETS, ARIMA, Random Forest, and XGBoost
through a single function without manually implementing
rolling backtesting, lag feature construction, recursive
forecasting, or model selection.

The package is designed for users who want a straightforward
approach to forecasting a single time series.

## Installation

Install the package from GitHub:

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
dataset, which contains monthly airline passenger counts
from 1949 to 1960.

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

### Example Results

| Model | RMSE | MAE |
|---|---:|---:|
| ETS | 9.430 | 8.266 |
| ARIMA | 16.582 | 14.789 |
| XGBoost | 23.663 | 18.398 |
| Random Forest | 28.192 | 24.245 |

In this example, ETS achieved the lowest RMSE and was
selected as the best-performing model.

Results may vary across software versions and environments.

## Returned Objects

| Output | Description |
|---|---|
| `best_model` | Name of the selected model |
| `scores` | Model evaluation scores and status |
| `backtest` | Detailed backtesting predictions and actual values |
| `forecast` | Future point forecasts and time indices |

For the complete list of arguments and returned objects,
refer to the function documentation:

```r
?select_forecaster
```

## Forecast Visualization

The forecast results can be plotted alongside the original
time series.

```r
plot(
  AirPassengers,
  xlim = c(1949, 1961.2),
  ylim = range(
    AirPassengers,
    result$forecast$predicted
  ),
  main = paste("Forecast using", result$best_model),
  xlab = "Year",
  ylab = "Passengers (thousands)"
)

lines(
  c(tail(time(AirPassengers), 1),
    result$forecast$time),
  c(tail(AirPassengers, 1),
    result$forecast$predicted),
  col = "blue",
  lwd = 2
)

legend(
  "topleft",
  legend = c("Observed", "Forecast"),
  col = c("black", "blue"),
  lty = 1,
  bty = "n"
)
```

## Usage Notes

For nonseasonal data, users can supply a numeric vector.
For seasonal data, an R `ts` object with an appropriate
frequency should be provided.

By default, model evaluation includes all forecast steps
from 1 to `h`.

For example, to evaluate only the second forecast step:

```r
result <- select_forecaster(
  AirPassengers,
  h = 2,
  score_horizons = 2
)
```

The function still returns both forecast steps, but only
the second step is used for model selection.

## Package Structure

The package provides one public function:

- `select_forecaster()`: Performs rolling backtesting,
  model comparison, model selection, and forecasting.

Four internal helper functions support the workflow:

- `whole_number()`: Validates integer parameters.
- `lag_features()`: Constructs lagged predictors.
- `fit_forecaster()`: Fits candidate forecasting models.
- `forecast_model()`: Generates multi-step forecasts.

These helper functions are intended for internal use.

## Limitations

- Supports one univariate time series at a time.
- Observations must be regularly spaced, sufficiently long,
  and free of missing or infinite values.
- Machine learning models use fixed hyperparameters.
- Only point forecasts are provided.
- The selected model depends on the specified backtesting
  settings and evaluation metric.
- Backtesting scores used for model selection do not provide
  an independent assessment of forecasting performance.

A separate holdout period is recommended for independent
evaluation.
