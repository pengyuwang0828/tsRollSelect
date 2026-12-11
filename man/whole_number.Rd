\name{whole_number}
\alias{whole_number}
\title{Validate a whole-number setting}
\description{
Checks integer settings used by the forecasting workflow and converts valid
values to R's integer type.
}
\usage{
whole_number(x, name, minimum)
}
\arguments{
  \item{x}{The value to check. It must be a single finite, integer-valued number.}
  \item{name}{Name of the setting to display if validation fails.}
  \item{minimum}{Smallest accepted value, inclusive.}
}
\details{
This internal helper also enforces the upper bound of R's integer type.
It raises an error when the value fails validation.
}
\value{A length-one integer.}
\examples{
tsRollSelect:::whole_number(2, "h", 1L)
}
\seealso{\code{\link{select_forecaster}}}
\keyword{internal}
