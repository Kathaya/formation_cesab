#' dl_wildfinder_data
#' 
#' A function that download a file from the wlidfinder github repository
#' 
#' @param filename a `character` the name of the file to download
#' @param path a `character` the path where to write the file


dl_wildfinder_data <- function (filename, path = here::here("data", "wildfinder")) {

  base_url <- "https://raw.githubusercontent.com/rdatatoolbox/datarepo/main/data/wildfinder/"

  ## Build full URL ----
  full_url <- paste0(base_url, filename)

  ## Build full path ----
  output_path <- file.path(path, filename)

  ## Download file ----
  utils::download.file(
    url = full_url,
    destfile = output_path,
    mode = "wb"
  )
  return(invisible(NULL))
}
  
