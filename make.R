
# Pour créer une licence
# usethis::use_gpl3_license()

## Installation des packages manquants ----
pak::local_install_deps()

## Chargement des packages et des fonctions R ----
devtools::load_all()

# Téléchargement des données
source(here::here("analyses", "download-data.R"))

