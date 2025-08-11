#' Asymptotic test for comparing the mean of two independent Conway-Maxwell-Poisson distribution with common dispersion parameter
#'
#' Let \eqn{X_{11},X_{12},X_{13},...,X_{1n_1}} and \eqn{X_{21},X_{22},X_{23},...,X_{2n_2}} be i.i.d random samples each of size \eqn{n_1} and \eqn{n_2} respectively, drawn from mCMP(\eqn{\mu_1},\eqn{\phi}) and mCMP(\eqn{\mu_2},\eqn{\phi}) distributions.
#'
#' Let \deqn{X_1 = \sum \limits _{i=1}^{n_1} X_{1i}} and \deqn{X_2 = \sum \limits _{i=1}^{n_2} X_{2i}.} The interest is to test the following hypotheses:
#'
#' \deqn{
#' {H}_0:\mu_1-\mu_2=d \text{\;\;\;vs\;\;\;}{ H}_1:\mu_1-\mu_2>d,
#' }
#' where \eqn{d \geq 0} denotes the fixed difference between the means.
#'
#' This function calculates an asymptotic P-value based on observed sum of samples, sample sizes, and a common dispersion parameter.
#' It is designed to compare the means of two independent Conway-Maxwell-Poisson distributions with a common dispersion parameter.
#'
#' @param k1 Observed sum of sample 1 (\eqn{X_1}).
#' @param k2 Observed sum of sample 2 (\eqn{X_2}).
#' @param n1 Total number of observations in sample 1.
#' @param n2 Total number of observations in sample 2.
#' @param d A specified fixed difference between the means (\eqn{d \geq 0}).
#' @param v Dispersion parameter (\eqn{\nu}) common to both distributions.
#' @return A numeric value representing the calculated P-value for the one-sided hypothesis test.
#' @examples
#' # Example usage:
#' cmptest(k1 = 10, k2 = 5, n1 = 100, n2 = 80, d = 0, v = 1)
#' cmptest(k1 = 0, k2 = 0, n1 = 50, n2 = 50, d = 0.1, v = 2)
#' @references
#'   \enumerate{\item Vaidyanathan, VS and Traison, T (2024).
#'     Tests for comparing the means of two independent Conway-Maxwell Poisson distributions.
#'     \emph{Communications in Statistics-Simulation and Computation}, 1--15.
#'   }
#' @importFrom stats pnorm
#' @export
cmptest <- function(k1, k2, n1, n2, d, v) {
  if (k1 == 0 & k2 == 0) {
    t_k1k2 = 0
  } else {
    var = ((k1 / n1) + ((v - 1) / (2 * v))) / (v * n1) + ((k2 / n2) + ((v - 1) / (2 * v))) / (v * n2)
    if (var <= 0) {
      t_k1k2 = 0
    } else {
      if ((k1 / n1 - k2 / n2 - d) <= 0) {
        t_k1k2 = 0
      } else {
        t_k1k2 = (k1 / n1 - k2 / n2 - d) / sqrt(var)
      }
    }
  }
  return(1 - pnorm(t_k1k2, 0, 1))
}
