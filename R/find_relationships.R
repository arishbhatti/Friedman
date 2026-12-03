#' Relationship locator between variables in a data frame
#'
#' This function takes variables from a data frame that has a minimum of 2 numeric columns and finds correlations,
#' sorting from strongest to weakest.
#'
#' @param data Must have a data frame with at least two numeric columns.
#'
#' @return This function called "find_relationships" produces a result whose class is named "relationship", which is a list that holds a table of variable pairs, their correlations
#' sorted from strongest to weakest, and "n_vars" which is the amount of numeric columns used.
#'
#' @examples
#' find_relationships(iris)
#' @export
find_relationships <- function(data) {

  # A check to make sure a data frame is being used.
  if (!is.data.frame(data)) {
    stop("Your data must be a data frame!", call. = FALSE)
  }

  # Here I began with a check to filter out columns containing text using a TRUE or FALSE method,
  # storing only numeric columns within "numeric_col".
  numeric_col <- data[sapply(data, is.numeric)]

  # Another check, making sure at least 2 numeric columns are available to be compared.
  if (ncol(numeric_col) < 2) {
    stop("Your data needs a minimum of 2 numeric columns!", call. = FALSE)
  }

  # Here the cor function is from "stats", and if a column has NA's then they will be ignored.
  correlations <- stats::cor(numeric_col, use = "pairwise.complete.obs")

  # The grid shows pairs twice which is unnecessary. upper.tri() marks what's above the diagonal
  # then which() returns the marked spots making each pair appear only once.
  upper_diag <- which(upper.tri(correlations), arr.ind = TRUE)

  # This builds a table with one row per pair of variables. var1 and var2 are the column headers and contain both sides
  # of the variable pairs. "correlation" is the correlation value of the variable pairs at their respective locations.
  pairs <- data.frame(
    var1 = colnames(correlations)[upper_diag[, 1]],
    var2 = colnames(correlations)[upper_diag[, 2]],
    correlation = correlations[upper_diag]
  )

  # Organizes the pairs to show the strongest correlations at the top. Also renumbers the rows after sorting.
  pairs <- pairs[order(-abs(pairs$correlation)), ]
  rownames(pairs) <- NULL

  # S3 class.
  structure(
    list(pairs = pairs, n_vars = ncol(numeric_col)),
    class = "relationship"
  )

}

