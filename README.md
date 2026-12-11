
# tsRollSelect

## Overview

`tsRollSelect` is an R package for automatic time series
forecasting model selection using rolling-origin backtesting.

The package helps users compare statistical and machine
learning models without manually implementing the entire
training, evaluation, and forecasting process.

## Key Features

- Compares four forecasting models:
  - Exponential Smoothing (ETS)
  - Autoregressive Integrated Moving Average (ARIMA)
  - Random Forest
  - XGBoost
- Uses expanding-window backtesting for consistent model evaluation.
- Supports RMSE and MAE as model selection criteria.
- Allows users to evaluate specific forecast horizons.
- Automatically refits the selected model using the full dataset.
- Returns detailed backtesting results and future point forecasts.
- Reports model failures and their reasons.

## Comparison with Existing Packages

Existing R packages such as
[forecast](https://pkg.robjhyndman.com/forecast/),
[modeltime](https://business-science.github.io/modeltime/),
[TSstudio](https://ramikrispin.github.io/TSstudio/), and
[foresightr](https://cran.r-project.org/package=foresightr)
provide tools for time series forecasting and model evaluation.

Rather than introducing new forecasting algorithms,
`tsRollSelect` focuses on integrating traditional statistical
models and machine learning models into a simple and
consistent evaluation workflow.

Users can compare ETS, ARIMA, Random Forest, and XGBoost
through a single function without manually implementing
rolling backtesting, lag feature construction, recursive
forecasting, or model selection.

The package is designed for users who want a straightforward
approach to forecasting a single time series.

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

The following results were obtained using the settings above.

| Model | RMSE | MAE |
|---|---:|---:|
| ETS | 9.430 | 8.266 |
| ARIMA | 16.582 | 14.789 |
| XGBoost | 23.663 | 18.398 |
| Random Forest | 28.192 | 24.245 |

ETS achieved the lowest RMSE and was selected as the
best-performing model in this example.

The package then refitted ETS using the full time series
and generated the following point forecasts:

| Horizon | Month | Predicted passengers (thousands) |
|---|---|---:|
| 1 | January 1961 | 441.80 |
| 2 | February 1961 | 434.12 |

Results may vary across software versions and environments.

## Function Arguments

The main function is `select_forecaster()`.

| Argument | Description | Default |
|---|---|---|
| `y` | Numeric vector or univariate time series | Required |
| `h` | Number of future observations to forecast | 1 |
| `initial` | Size of the first training window | Automatic |
| `n_origins` | Maximum number of rolling forecast origins | 5 |
| `metric` | Model ranking criterion: RMSE or MAE | RMSE |
| `lags` | Lagged predictors for machine learning models | Automatic |
| `seed` | Random seed for machine learning models | 1 |
| `score_horizons` | Forecast steps included in model evaluation | All steps |

For detailed documentation, run:

```r
?select_forecaster
```

## Returned Objects

The function returns a list containing:

| Output | Description |
|---|---|
| `best_model` | Name of the selected forecasting model |
| `metric` | Metric used for model selection |
| `score_horizons` | Forecast steps used for scoring |
| `scores` | RMSE, MAE, evaluation status, and failure reasons |
| `backtest` | Detailed predictions and actual observations from each forecast origin |
| `forecast` | Future point forecasts and their time indices |
| `fit` | Model refitted using the full dataset |

## Forecast Visualization

The returned forecasts can be plotted alongside the
original time series.

```r
plot(
  AirPassengers,
  xlim = c(1949, 1962),
  ylim = range(
    AirPassengers,
    result$forecast$predicted
  ),
  main = paste(
    "AirPassengers Forecast -",
    result$best_model
  ),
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
For seasonal data, users should provide an R `ts` object
with the appropriate frequency, such as `frequency = 12`
for monthly observations with annual seasonality.

By default, model selection uses prediction errors from
all forecast steps.

For example, when `h = 2`, errors from both forecast steps
are included in model evaluation.

To evaluate only the second forecast step, use:

```r
result <- select_forecaster(
  AirPassengers,
  h = 2,
  score_horizons = 2
)
```

The function still returns forecasts for both steps,
but only the second step is used for model selection.

## Package Structure

The package contains one public function:

- `select_forecaster()`: Performs rolling backtesting,
  model comparison, model selection, and forecasting.

Four internal helper functions support the workflow:

- `whole_number()`: Validates integer parameters.
- `lag_features()`: Constructs lagged predictors.
- `fit_forecaster()`: Fits candidate forecasting models.
- `forecast_model()`: Generates multi-step forecasts.

These helper functions are intended for internal use.

## Testing and Validation

The package was independently tested to evaluate its
functionality, numerical accuracy, and robustness.

| Test | Result |
|---|---|
| Package installation and loading | Passed |
| Basic forecasting functionality | Passed |
| Independent RMSE and MAE calculations | Passed |
| Automatic model selection | Passed |
| Reproducibility with a fixed seed | Passed |
| Different forecast horizons | Passed |
| Different simulated time series patterns | Passed |
| Invalid input handling | Passed |
| Future data perturbation test | Passed |

The simulation-based tests included white noise, linear
trend, seasonal, and autoregressive time series.

In the future data perturbation test, observations after
the first rolling origin were modified. Predictions from
all four models at that origin remained unchanged.

All manually executed validation tests passed under
the tested conditions.

## Limitations

- Supports one univariate time series at a time.
- Observations must be regularly spaced, sufficiently long,
  and free of missing or infinite values.
- Machine learning models use fixed hyperparameters.
- Only point forecasts are provided.
- The selected model depends on the specified backtesting
  settings and evaluation metric.
- Backtesting scores are used for model selection and are
  not an independent evaluation of the selected model.

Users should reserve a separate holdout period when an
independent assessment of forecasting performance is needed.
