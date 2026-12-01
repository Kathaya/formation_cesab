## Installation des packages manquants ----
pak::local_install_deps()

## Chargement des packages et des fonctions R ----
devtools::load_all()

quarto::quarto_render("index.qmd")

?prep_data
