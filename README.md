
# Friedman

This is my first ever R package where I attempted to explore how the numeric variables in a data set relate to one another. It finds the correlation between every pair of numeric columns, ranks the pairs from strongest to weakest, and shows the strongest ones in a bar chart.

It's primarily meant for a first look at a new data set, when you want to know which variables move together before going further. The goal was to produce something quick and easy which makes repetitive correlation finding more efficient.

## Installation

```r
install.packages("devtools")
devtools::install_github("arishbhatti/Friedman")
```

## Example

```r
library(Friedman)

# Find the relationships between all numeric columns
find_relationships(iris)

# Plot the strongest relationships
plot(find_relationships(iris))

# Show only the 5 strongest pairs
plot(find_relationships(mtcars), n = 5)
```

"find_relationships()" prints a table with one row per pair of variables, sorted by correlation strength.

## What is included

- "find_relationships()" - Finds the correlation between every pair of numeric columns and returns a "relationship" object. 
- "print()" for "relationship" objects - Prints the result as a readable table.
- "plot()" for "relationship" objects - Draws a bar chart of the strongest pairs. Use "n" to choose how many bars.

Open help pages with "?find_relationships", "?print.relationship" or "?plot.relationship".

## AI use statement

For this R package I used Claude which helped me in these ways:
- Overall guidance on how I could bring my project to life as this is my first experience with R packages. Gave me suggestions on the scope of my project.
- Major helper in code debugging since I was unfamiliar with many commands and syntax used in R packages.
- Overall review of my work such as how good my documentation and comments were, professionalism of my code and warnings on errors it could throw, whether
  I was missing important parts of the assignment prior to submission, etc.

What I did:
- I wrote the code, only making adjustments to it for debugging reasons.
- Documentation.
- Comments.
- Decided on what the project would be about.
- Help pages.
- README.
