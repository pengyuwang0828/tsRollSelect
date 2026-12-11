\name{forecast_model}
\alias{forecast_model}
\title{Generate point forecasts from a fitted candidate}
\description{
Forecasts the next \code{h} observations from an existing model fit.
}
\usage{
forecast_model(fit, model, y, h, lags)
}
\arguments{
  \item{fit}{A fitted object from \code{\link{fit_forecaster}}.}
  \item{model}{The model name used to create \code{fit}.}
  \item{y}{Training history in chronological order. The tree models use its
  most recent values to construct lag features.}
  \item{h}{Positive integer number of future observations to predict.}
  \item{lags}{For a tree model, the same lag offsets used during fitting.}
}
\details{
ETS and ARIMA return point forecasts through the \pkg{forecast} package.
For Random Forest and XGBoost, each predicted value is added to the history
before computing the features for the next step. The helper raises an error
if any forecast is nonfinite or the returned length differs from \code{h}.
}
\value{A numeric vector of \code{h} point forecasts in chronological order.}
\examples{
y <- as.numeric(datasets::Nile)[1:30]
fit <- tsRollSelect:::fit_forecaster("ETS", y, period = 1L, lags = 1:3, seed = 1L)
tsRollSelect:::forecast_model(fit, "ETS", y, h = 2L, lags = 1:3)
}
\seealso{\code{\link{fit_forecaster}}, \code{\link{select_forecaster}}}
\keyword{internal}
