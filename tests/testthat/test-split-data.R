# Regular Case
test_that("`split_data` should return a list with train + test dataframes,
          train and test have overlaps, split sizes are correct, and rows are
          preserved given a standard dataframe, split, and seed", {
  result <- evaltools::split_data(simple_df, 0.8, seed = 123)
  overlap <- intersect(result$train$id, result$test$id)
  combined <- sort(c(result$train$id, result$test$id))

  expect_length(overlap, 0)
  expect_true(is.list(result))
  expect_named(result, c("train", "test"))
  expect_s3_class(result$train, "data.frame")
  expect_s3_class(result$test, "data.frame")
  expect_equal(nrow(result$train), 8)
  expect_equal(nrow(result$test), 2)
  expect_equal(combined, simple_df$id)
})

# Regular Case
test_that("`split_data` should return train and test with same columns given
          a standard dataframe, split, and seed", {
  result <- evaltools::split_data(simple_df, 0.8, seed = 123)

  expect_equal(names(result$train), names(simple_df))
  expect_equal(names(result$test), names(simple_df))
  expect_equal(ncol(result$train), ncol(result$test))
})

# Regular Case
test_that("`split_data` should return the same train and test given the same
          a standard dataframe, split, and seed", {
  result1 <- evaltools::split_data(df_20, 0.8, seed = 123)
  result2 <- evaltools::split_data(df_20, 0.8, seed = 123)

  expect_equal(result1, result2)
})

# Regular Case
test_that("`split_data` should return different train and test given different
          a standard dataframe, split, and seed", {
  result1 <- evaltools::split_data(df_20, 0.8, seed = 123)
  result2 <- evaltools::split_data(df_20, 0.8, seed = 456)

  expect_false(identical(result1, result2))
})

# Edge Case
test_that("`split_data` should return one row over both train and test given
          a one row dataframe with standard split, and seed", {
  df <- data.frame(x = 1)

  result <- evaltools::split_data(df, 0.8, seed = 123)

  expect_equal(nrow(result$train) + nrow(result$test), 1)
  expect_s3_class(result$train, "data.frame")
  expect_s3_class(result$test, "data.frame")
})

# Edge Case
test_that("`split_data` should return empty train and test given
          a empty dataframe with standard split, and seed", {
  df <- data.frame(x = numeric(0))

  result <- evaltools::split_data(df, 0.8, seed = 123)

  expect_equal(nrow(result$train), 0)
  expect_equal(nrow(result$test), 0)
})

# Error Case
test_that("`split_data` should throw an error when input dataframe is the
          wrong type (not a dataframe)", {
  expect_error(
    evaltools::split_data(non_df_input, 0.8),
    "data must be a data frame"
  )
})

# Error Case
#split <= 0 or >= 1
test_that("`split_data` should throw an error when input split is not
          >=0 and <= 1", {
  expect_error(evaltools::split_data(simple_df, -0.1))
  expect_error(evaltools::split_data(simple_df, 1.5))
  expect_error(evaltools::split_data(simple_df, 0))
  expect_error(evaltools::split_data(simple_df, 1))
})
