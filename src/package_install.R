ensure_default_cran_mirror <- function(url = "https://cloud.r-project.org") {
  repos <- getOption("repos")
  if (!is.character(repos)) repos <- character()

  cran <- unname(repos["CRAN"]) # yields NA if CRAN isn't set
  if (is.na(cran) || cran %in% c("", "@CRAN@")) {
    repos["CRAN"] <- url
    options(repos = repos)
  }
}

load_packages <- function(pkgs = c("tidyverse", "gapminder")) { # load tidyverse and gapminder packages
  missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)] # check if packages are installed
  if (length(missing) > 0) {
    install.packages(missing, dependencies = TRUE) # install packages if not installed
  }
  for (p in pkgs) {
    library(p, character.only = TRUE) # load packages
  }
}