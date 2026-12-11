\name{fit_forecaster}
\alias{fit_forecaster}
\title{Fit one candidate forecasting model}
\description{
Fits one of the four models considered by \code{\link{select_forecaster}}
using the observations supplied by the caller.
}
\usage{
fit_forecaster(model, y, period, lags, seed)
}
\arguments{
  \item{model}{One of \code{"ETS"}, \code{"ARIMA"}, \code{"Random Forest"},
  or \code{"XGBoost"}.}
  \item{y}{Numeric training observations in chronological order.}
  \item{period}{Seasonal frequency supplied to ETS and ARIMA.}
  \item{lags}{Positive integer lag offsets used by the tree models.}
  \item{seed}{Integer seed used for machine learning fits.}
}
\details{
ETS and automatic ARIMA fit the supplied history as a \code{ts} series.
Random Forest and XGBoost train one-step regression models on lagged
observations. The first training target is the first observation for which
every lag exists. The tree models use fixed hyperparameters.
}
\value{The fitted model object returned by the underlying R package.}
\examples{
y <- as.numeric(datasets::Nile)[1:30]
fit <- tsRollSelect:::fit_forecaster("ETS", y, period = 1L, lags = 1:3, seed = 1L)
class(fit)
}
\seealso{\code{\link{lag_features}}, \code{\link{forecast_model}}}
\keyword{internal}
