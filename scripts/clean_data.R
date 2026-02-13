# Purpose: Clean the data for the analysis
#
# - We'll use `gapminder` data:
#   - countries (categorized by continent) measured across multiple years
#   - key variables: life expectancy, population, GDP per person

# Load packages
source("src/package_install.R")
ensure_default_cran_mirror()
load_packages()

# Make an output folder for outputs
dir.create("output", showWarnings = FALSE, recursive = TRUE)

# Tidy data for figure 1
gapminder_2007 <- gapminder %>%
  filter(year == 2007) %>%
  select(country, continent, year, lifeExp, gdpPercap, pop)

# Tidy data for figure 2
gapminder_ribbon <- gapminder %>%
  filter(year >= 1952 & year <= 2007) %>%
  select(country, continent, year, lifeExp, gdpPercap, pop)

# - lifeExp_q25 / lifeExp_q75: 25th and 75th percentiles (IQR band)
# - lifeExp_median: median life expectancy
# - lifeExp_wmean: population-weighted mean life expectancy
fig2_data <- gapminder_ribbon %>%
  dplyr::group_by(continent, year) %>%
  dplyr::summarise(
    lifeExp_q25  = stats::quantile(lifeExp, 0.25, na.rm = TRUE),
    lifeExp_q75  = stats::quantile(lifeExp, 0.75, na.rm = TRUE),
    lifeExp_median = stats::median(lifeExp, na.rm = TRUE),
    lifeExp_wmean  = stats::weighted.mean(lifeExp, w = pop, na.rm = TRUE),
    .groups        = "drop"
  )
