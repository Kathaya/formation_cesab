downloadFile <- function(path, base_url, filename) {
  ## Build full URL ----
  full_url <- paste0(base_url, filename)

  ## Build full path ----
  dest_file <- file.path(path, filename)

  ## Download file ----
  utils::download.file(
    url = full_url,
    destfile = dest_file,
    mode = "wb"
  )
}