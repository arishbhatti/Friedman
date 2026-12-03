
#' Function Output Organization
#'
#' This method just makes find_relationships result look less messy.
#'
#' @param x The result of find_relationships.
#' @param ... Extra.
#'
#' @return Prints a nicer looking version of find_relationships output and makes sure
#' the result is not printed twice by using "invisible(x)".
#'
#' @examples
#' find_relationships(iris)
#' @export
print.relationship <- function(x, ...) {

  # Here I made a specified method to make the result of my "find_relationships" function look better.
  cat("These are the relationships between", x$n_vars, "numeric variables\n\n")

  print(x$pairs, row.names = FALSE)
  invisible(x)

}

#' Bar Plot Creation
#'
#' Makes a bar chart out of find_relationships result.
#'
#' @param x The result of find_relationships.
#' @param n this controls the number of bars in the plot. Has a default value of 10.
#' @param ... Extra.
#'
#' @return Creates a bar chart from the result of find_relationships. Sorts the relationships from strongest
#' to weakest correlations as well.
#'
#' @examples
#' plot(find_relationships(iris))
#' @export
plot.relationship <- function(x, n = 10, ...) {

  # Counts how many rows in find_relationships result. Then, min() will take least amount of rows making sure no blank rows are made
  # by expecting too many bars than pair amounts available. Seq_len turns that into row numbers: 1, 2, 3, 4,... which the brackets pick from.
  plot_pairs <- x$pairs[seq_len(min(n, nrow(x$pairs))), ]

  # Takes from variable name columns and combines them with paste(), making the y-axis values.
  plot_pairs$pair <- paste(plot_pairs$var1, "|", plot_pairs$var2)

  # Basic bar plot set up code. Also orders the correlations from strongest to weakest.
  ggplot2::ggplot(plot_pairs, ggplot2::aes(x = correlation, y = stats::reorder(pair, abs(correlation)))) +
    ggplot2::geom_col() +
    ggplot2::labs(
      title = "Variable Relationships",
      x = "Correlations",
      y = "Variable Pairs"
    ) +
    ggplot2::theme(plot.title = ggplot2::element_text(hjust = .5))
}
