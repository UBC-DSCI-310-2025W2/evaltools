# Regular Case
test_that("`make_numeric_boxplot` should return a ggplot object with a `GeomBoxplot` layer
            and a title given normal input title and dataframe", {
  p <- evaltools::make_numeric_boxplot(
    df_two_vars,
    title = "Figure 1: Boxplots of Numeric Features"
  )
  expect_s3_class(p, "ggplot")
  geoms <- vapply(p$layers, function(x) class(x$geom)[1], character(1))
  expect_true("GeomBoxplot" %in% geoms)
  expect_equal(p$labels$title, "Figure 1: Boxplots of Numeric Features")
})

# Regular Case
test_that("`make_numeric_boxplot` should return a ggplot object with a `GeomBoxplot` layer,
          title, custom x-label angle and size given normal input title and dataframe with additional
          x-label angle and size inputs", {
  p <- evaltools::make_numeric_boxplot(
    df_bounce_style,
    title = "Figure 2: Boxplots of BounceRates and ExitRates",
    x_label_angle_degrees = 30,
    x_label_size = 11
  )
  expect_s3_class(p, "ggplot")
  expect_equal(p$labels$title, "Figure 2: Boxplots of BounceRates and ExitRates")
})

# Edge Case
test_that("`make_numeric_boxplot` should return a ggplot object with a `GeomBoxplot` layer
          and title given minimal rows in dataframe and title", {
  p <- evaltools::make_numeric_boxplot(df_minimal, title = "Minimal")
  expect_s3_class(p, "ggplot")
  expect_no_error(ggplot2::ggplot_build(p))
})

# Error Case
test_that("`make_numeric_boxplot` should throw an error when Variable column
          is missing in input dataframe", {
  bad <- data.frame(Value = 1:3)
  expect_error(
    evaltools::make_numeric_boxplot(bad, title = "Bad"),
    "Variable"
  )
})

# Error Case
test_that("`make_numeric_boxplot` should throw an error when Value column
          is missing in input dataframe", {
  bad <- data.frame(Variable = c("a", "b"))
  expect_error(
    evaltools::make_numeric_boxplot(bad, title = "Bad"),
    "Value"
  )
})
