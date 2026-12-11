\name{lag_features}
\alias{lag_features}
\title{Create lag features for a time series}
\description{
Builds the predictor matrix used by Random Forest and XGBoost.
}
\usage{
lag_features(y, targets, lags)
}
\arguments{
  \item{y}{Numeric series in chronological order.}
  \item{targets}{Integer indices of the observations to predict.}
  \item{lags}{Positive integer offsets. Each target must have enough
  preceding observations for all requested lags.}
}
\details{
The entry for target \eqn{t} and lag \eqn{k} comes from position \eqn{t-k}.
During recursive forecasting, a lag can refer to a prediction from an earlier
step. This helper relies on its caller to supply valid indices.
}
\value{
A matrix with one row per target and columns named for the requested lags,
such as \code{lag1} and \code{lag2}.
}
\examples{
tsRollSelect:::lag_features(c(10, 12, 15, 18), targets = 3:4, lags = 1:2)
}
\seealso{\code{\link{fit_forecaster}}, \code{\link{forecast_model}}}
\keyword{internal}
