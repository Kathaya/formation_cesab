#' create_plot
#' a function to plot from a dataframe 2 columns x and y
#' @param data a `data.frame` containing the dattas
#' @param x a `character` naming the column to use as x
#' @param y a `character` naming the column to use as x
#' @param title a `character` giving the title for the plot
#'
#' @returns an ggplot2 object of the desired graph
#'
create_plot <- function(data, x, y, title) {
  plot <- ggplot(data, aes(x = get(x), y = get(y))) +
    geom_col(fill = "steelblue4") +
    labs(
      title = title
    ) +
    theme_minimal()

  return(plot)
}
