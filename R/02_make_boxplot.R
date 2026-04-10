#' Boxplot of numeric variables in long format
#'
#' Builds a ggplot2 boxplot for exploratory plots where each row is one
#' observation of a numeric variable, with columns `Variable` and `Value`.
#'
#' @param data A data frame with columns `Variable` and `Value`.
#' @param title Character; plot title.
#' @param y_label Character; y-axis label (default `"Value"`).
#' @param x_label_angle_degrees Numeric; angle for x-axis category labels.
#' @param x_label_size Numeric; font size for x-axis category labels.
#' @export
#'
#' @importFrom rlang .data
#'
#' @return A ggplot object.
#' @examples
#' df_rate_style <- data.frame(
#'   Variable = rep(c("HighRate", "LowRate"), each = 4),
#'   Value = c(0.1, 0.2, 0.15, 0.3, 0.05, 0.12, 0.08, 0.2)
#' )
#' p <- evaltools::make_numeric_boxplot(
#'   df_rate_style,
#'   title = "Figure 2: Boxplots of HighRate and LowRate",
#'   x_label_angle_degrees = 30,
#'   x_label_size = 11
#' )
#' p$labels$title
make_numeric_boxplot <- function(
    data,
    title,
    y_label = "Value",
    x_label_angle_degrees = 45,
    x_label_size = 10
) {
  required <- c("Variable", "Value")
  if (!all(required %in% names(data))) {
    stop("data must contain columns: ", paste(required, collapse = ", "), call. = FALSE)
  }

  ggplot2::ggplot(data, ggplot2::aes(x = .data[["Variable"]], y = .data[["Value"]])) +
    ggplot2::geom_boxplot(outlier.colour = "red", outlier.shape = 16) +
    ggplot2::theme_minimal(base_size = 14) +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(
        angle = x_label_angle_degrees,
        hjust = 1,
        size = x_label_size
      )
    ) +
    ggplot2::labs(title = title, x = "", y = y_label)
}
