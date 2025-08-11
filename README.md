---
editor_options: 
  markdown: 
    wrap: 72
---

**cmptest**

:   is an R package that provides an asymptotic test for comparing the
    means of two independent Conway-Maxwell-Poisson (CMP) distributions
    with a common dispersion parameter.

Description: This package implements a statistical test designed for
situations where you have two independent random samples,
\eqn{X_{11},X_{12},X_{13},...,X_{1n_1}} and
\eqn{X_{21},X_{22},X_{23},...,X_{2n_2}}, drawn from
mCMP(\eqn{\mu_1},\eqn{\phi}) and mCMP(\eqn{\mu_2},\eqn{\phi})
distributions, respectively.

The primary function addresses the hypothesis test: \deqn{
{H}_0:\mu_1-\mu_2=d \text{\;;;vs\;;;}{ H}_1:\mu_1-\mu_2>d,
} where \eqn{d \geq 0} represents a fixed difference between the means.

Installation You can install the development version of cmptest directly
from GitHub using the devtools package:

```         
# Install devtools if you haven't already
#install.packages("devtools")
devtools::install_github("TRAISON-T/cmptest")
```

Usage Once installed, you can load the package and use the cmptest()
function:

# Load the package

library(cmptest)

# Example 1: Basic usage

# k1: Observed sum of sample 1

# k2: Observed sum of sample 2

# n1: Total observations in sample 1

# n2: Total observations in sample 2

# d: Specified difference between means (e.g., 0 for equality)

# v: Common dispersion parameter

result1 \<- cmptest(k1 = 10, k2 = 5, n1 = 100, n2 = 80, d = 0, v = 1)
print(result1)

# Example 2: With zero sums and a specified difference

result2 \<- cmptest(k1 = 0, k2 = 0, n1 = 50, n2 = 50, d = 0.1, v = 2)
print(result2)

Function Parameters k1: Observed sum of sample 1 (\eqn{X_1}).

k2: Observed sum of sample 2 (\eqn{X_2}).

n1: Total number of observations in sample 1.

n2: Total number of observations in sample 2.

d: A specified fixed difference between the means (\eqn{d \geq 0}).

v: Dispersion parameter (\eqn{\nu}) common to both distributions.

Reference The statistical test implemented in this package is based on
the following publication:

Vaidyanathan, VS and Traison, T (2024). Tests for comparing the means of
two independent Conway-Maxwell Poisson distributions. Communications in
Statistics-Simulation and Computation, 1--15.
