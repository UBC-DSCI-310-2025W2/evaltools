# Regular Case
test_that("`scale_with_train_params` should return data scaled by training data with
          mean ~0 and sd ~1 per column. It should also return a list with proper column names
          and consistent row rounts given standard input dataframes", {
  result <- evaltools::scale_with_train_params(train_normal, test_normal)

  col_means <- colMeans(result$X_train_scaled)
  col_sds   <- apply(result$X_train_scaled, 2, sd)

  expect_true(all(abs(col_means) < 1e-10))
  expect_true(all(abs(col_sds - 1) < 1e-10))
  expect_type(result, "list")
  expect_named(result, c("X_train_scaled", "X_test_scaled"))
  expect_equal(nrow(result$X_train_scaled), nrow(train_normal))
  expect_equal(nrow(result$X_test_scaled),  nrow(test_normal))
  expect_equal(ncol(result$X_train_scaled), ncol(train_normal))
  expect_equal(ncol(result$X_test_scaled),  ncol(test_normal))
})

# Edge Case
test_that("`scale_with_train_params` should return scaled train and test data
          based on training data. It should also return a list with proper column names
          and consistent row counts with given small/minimal dataframes", {
  result <- evaltools::scale_with_train_params(train_single, test_single)

  train_mean <- mean(c(1, 2, 3))
  train_sd   <- sd(c(1, 2, 3))
  expected   <- (c(4, 5) - train_mean) / train_sd

  expect_equal(result$X_test_scaled$a, expected)
  expect_type(result, "list")
  expect_named(result, c("X_train_scaled", "X_test_scaled"))
  expect_equal(nrow(result$X_train_scaled), nrow(train_single))
  expect_equal(nrow(result$X_test_scaled),  nrow(test_single))
  expect_equal(ncol(result$X_train_scaled), ncol(train_single))
  expect_equal(ncol(result$X_test_scaled),  ncol(test_single))
})

# Error Case
test_that("`scale_with_train_params` should throw an error when X_train
          is not a data frame", {
  expect_error(
    evaltools::scale_with_train_params(not_a_df, test_normal),
    "`X_train` must be a data frame."
  )
})

# Error Case
test_that("`scale_with_train_params` should throw an error when X_test
          is not a data frame", {
  expect_error(
    evaltools::scale_with_train_params(train_normal, not_a_df),
    "`X_test` must be a data frame."
  )
})

# Error Case
test_that("`scale_with_train_params` should throw an error when column
          names do not match", {
  expect_error(
    evaltools::scale_with_train_params(train_mismatch, test_mismatch),
    "must have the same column names"
  )
})

# Error Case
test_that("`scale_with_train_params` should throw an error when X_train
          has zero variance column", {
  expect_error(
    evaltools::scale_with_train_params(train_zero_var, test_zero_var),
    "zero variance"
  )
})

# Error Case
test_that("`scale_with_train_params` should throw an error when X_train
          is empty", {
  expect_error(
    evaltools::scale_with_train_params(train_empty, test_empty),
    "`X_train` must not be empty."
  )
})
