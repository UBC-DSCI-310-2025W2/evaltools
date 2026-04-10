<!-- README.md is generated from README.Rmd. Please edit that file -->

# evaltools

<!-- badges: start -->
[![R-CMD-check](https://github.com/UBC-DSCI-310-2025W2/evaltools/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/UBC-DSCI-310-2025W2/evaltools/actions/workflows/R-CMD-check.yaml)
[![Codecov test coverage](https://codecov.io/gh/UBC-DSCI-310-2025W2/evaltools/graph/badge.svg)](https://app.codecov.io/gh/UBC-DSCI-310-2025W2/evaltools)
<!-- badges: end -->

evaltools is an R package that provides helper functions for common steps
in binary classification analysis workflows. It covers train/test splitting,
leakage-safe feature scaling, confusion matrix construction, and exploratory
boxplot visualisation. The package was developed as part of the DSCI 310
reproducible data science course at the University of British Columbia.

## How evaltools fits in the R ecosystem

Several R packages address similar tasks. The
[caret](https://topepo.github.io/caret/) and
[tidymodels](https://www.tidymodels.org/) packages provide comprehensive
modelling pipelines that include splitting and preprocessing, but they require
learning a larger framework to perform simple steps. evaltools offers
lightweight, self-contained functions that are easier to use in teaching
settings where transparency and explicitness matter more than abstraction.

For scaling specifically, `base::scale()` scales a single matrix in isolation,
making it easy to accidentally compute test-set statistics;
`scale_with_train_params()` makes the correct behaviour the only option. For
confusion matrices, `caret::confusionMatrix()` returns a complex object;
`create_confusion_matrix()` extracts the most useful outputs into a tidy list
that is straightforward to pass to downstream plotting or reporting code.

## Installation

You can install the development version of evaltools from GitHub with:

``` r
# install.packages("remotes")
remotes::install_github("UBC-DSCI-310-2025W2/evaltools")
```

## Functions

evaltools provides four functions:

- `split_data()` — splits a data frame into training and test sets by a given proportion
- `scale_with_train_params()` — standardises training and test features using training-set means and standard deviations only, preventing data leakage
- `create_confusion_matrix()` — wraps `caret::confusionMatrix()` and returns a tidy list with a long-format count table, overall metrics, and per-class metrics
- `make_numeric_boxplot()` — builds a ggplot2 boxplot for a long-format data frame with `Variable` and `Value` columns

## Usage

``` r
library(evaltools)

# Split data
df <- data.frame(x = 1:100, y = rnorm(100))
sets <- split_data(df, split = 0.8, seed = 42)

# Scale using training parameters only
train_features <- data.frame(a = c(1, 2, 3), b = c(10, 20, 30))
test_features  <- data.frame(a = c(4, 5),    b = c(40, 50))
scaled <- scale_with_train_params(train_features, test_features)
scaled$X_train_scaled

# Build a confusion matrix
levels <- c("No", "Yes")
preds  <- factor(c("Yes", "No", "Yes", "Yes"), levels = levels)
actual <- factor(c("Yes", "Yes", "No", "Yes"), levels = levels)
cm <- create_confusion_matrix(preds, actual, levels, positive_label = "Yes")
cm$table
cm$metrics[["Accuracy"]]

# Boxplot
long_df <- data.frame(
  Variable = rep(c("PageValues", "BounceRates"), each = 5),
  Value    = c(rnorm(5, 10, 2), rnorm(5, 0.05, 0.01))
)
make_numeric_boxplot(long_df, title = "Feature distributions")
```

## License

This package is released under the [MIT License](LICENSE.md).