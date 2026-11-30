
# Création du repo
dir.create(path, showWarnings = FALSE, recursive = TRUE)

path <- here::here("data", "wildfinder")

# Fichier 1
filename <- "wildfinder-ecoregions_list.csv"
dl_wildfinder_data(filename, path)

# Fichier 2
filename <- "wildfinder-ecoregions_species.csv"
dl_wildfinder_data(filename, path)

# Fichier 3
filename <- "wildfinder-mammals_list.csv"
dl_wildfinder_data(filename, path)



