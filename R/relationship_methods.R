
# Here I made a specified function to make the result of my "find_relationships" function look better.
#' @export
print.relationship <- function(x, ...) {

cat("These are the relationships between", x$n_vars, "numeric variables\n\n")

print(x$pairs, row.names = FALSE)
invisible(x)

}
