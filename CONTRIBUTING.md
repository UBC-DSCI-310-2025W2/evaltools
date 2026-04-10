# Contributing to evaltools

We welcome contributions from anyone interested in improving evaltools.
Please read this document before submitting issues or pull requests.

## How to report a bug or request a feature

Please open an issue on the
[GitHub issue tracker](https://github.com/UBC-DSCI-310-2025W2/evaltools/issues)
and include a clear description of the problem or proposed feature. For bugs,
include a minimal reproducible example if possible.

## How to contribute code

1. Fork the repository and create a new branch from `main` for your changes.
2. Make your changes, following the [tidyverse style guide](https://style.tidyverse.org/)
   for R code.
3. Add or update tests in the `tests/testthat/` directory to cover your changes.
   All new functions must have unit tests.
4. Run `devtools::test()` locally to confirm that all tests pass.
5. Update documentation using `devtools::document()` if you change or add
   any exported functions.
6. Open a pull request against the `main` branch with a clear description of
   what you changed and why.

Pull requests will be reviewed by at least one team member before merging.
We aim to respond within seven days.

## Code of conduct

All contributors are expected to abide by our
[Code of Conduct](CODE_OF_CONDUCT.md). Please read it before participating.