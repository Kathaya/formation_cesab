#' Title
#'
#' @param df_eco_list a `data.frame`
#' @param df_eco_sp a `data.frame`
#' @param df_eco_mam a `data.frame`
#' @param family a `character` name of the family you wanna filter
#'
#' @returns a data.frame with 2 columns the name of the species and the number of bioregion the
#' specues is present in
#'
#' @export
#' @examples
prep_data <- function(df_eco_list, df_eco_sp, df_eco_mam, family) {
  #Fusion des JDD et filtre sur els Ursidae
  df_merged <- df_eco_list |>
    dplyr::left_join(df_eco_sp) |>
    dplyr::left_join(df_eco_mam) |>
    dplyr::filter(family == .env$family)

  # Extraction du nombre de bioregions par espece
  filtered_per_region <- df_merged |>
    dplyr::group_by(species) |>
    dplyr::summarize(necoregion = dplyr::n_distinct(ecoregion))

  return(filtered_per_region)
}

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
