

# Purpose: Generate the graphs for the analysis
#
# - We'll use the data from the `clean_data.R` script
# - We'll generate the graphs for the analysis

# Run clean_data.R
source("scripts/clean_data.R")

# Figure 1: Plot of life expectancy vs. GDP per capita
fig1 <- ggplot(
               gapminder_2007, 
               aes(
               x = log(gdpPercap), 
               y = lifeExp, 
               size = pop, 
               color = continent)) +
  geom_point(alpha = 0.7) +
  scale_x_continuous(
    breaks = log(c(500, 1000, 2000, 5000, 10000, 20000, 50000)),
    labels = function(x) scales::dollar_format(accuracy = 1)(exp(x))
  ) + 
  scale_y_continuous(
    breaks = c(40, 50, 60, 70, 80)
  ) +
  scale_size_area(
    breaks = c(1e6, 1e7, 1e8, 1e9),
    labels = function(x) toupper(scales::comma(x)),
    name = "Population"
  ) +
  scale_color_discrete(name = "") +
  labs(
    x = "GDP per person", 
    y = "Life expectancy",
    title = "Health and wealth across countries (2007)",
    subtitle = "Point area ... population; lines are fitted trends (overall + within continent)",
    caption = "Data: gapminder package"
  ) +
  theme_minimal() +
  theme(
    axis.ticks = element_blank(),
    legend.position = "top",
    legend.direction = "horizontal",
    legend.box = "horizontal",  # continent and population legends side by side
    legend.justification = "left",
    legend.margin = margin(t = 0, b = 5),
    legend.spacing.x = unit(0.02, "cm"),  # reduced spacing between legend items
    legend.spacing = unit(0.05, "cm"),    # reduced spacing between legend groups
    legend.text = element_text(size = 6),   # smaller legend text
    legend.title = element_text(size = 6),
    plot.title = element_text(
      size = 14,
      margin = margin(b = 4)
    ),
    plot.subtitle = element_text(
      size = 10,
      color = "gray40",
      margin = margin(b = 8)
    ),
    plot.caption = element_text(
      size = 8,
      color = "gray50",
      margin = margin(t = 4)
    ),
    plot.margin = margin(t = 4, r = 4, b = 4, l = 4),
    legend.key.size = unit(0.3, "cm")  # smaller legend keys
  ) +
  guides( # legend for the continent
    color = guide_legend(
      order = 1,
      override.aes = list(size = 1.5),  # smaller points next to continent names
      nrow = 1
    ),
    size = guide_legend( # legend for the population
      order = 2,
      override.aes = list(
        color = rep("black", 4),
        shape = rep(19, 4),             # solid circles
        size  = c(.5, 1, 3, 5),      # smaller population circles
        linetype = 0                    # no line
      ),
      show.limits = FALSE
    )
  )

fig1 <- fig1 + # add overall trend line
  geom_smooth(
    aes(group = 1),
    method = "lm",
    se = FALSE,
    color = "black",
    linewidth = 1
  )

fig1 <- fig1 +
  geom_smooth(
    aes(group = continent),
    method = "lm",
    se = FALSE,
    linewidth = 0.8
  )
ggsave("output/figure_1.pdf", fig1, width = 7, height = 5)



# Figure 2: Ribbon plot of life expectancy by continent from 1952 to 2007
# Compute per-continent life expectancy summaries:

fig2 <- ggplot(
  fig2_data,
  aes(x = year, group = continent)
) +
  geom_ribbon(
    aes(ymin = lifeExp_q25, ymax = lifeExp_q75),
    fill = "gray80",
    alpha = 0.6
  ) +
  geom_line(
    aes(y = lifeExp_median),
    color = "steelblue",
    linewidth = 0.7
  ) +
  geom_line(
    aes(y = lifeExp_wmean),
    color = "orange",
    linetype = "dashed",
    linewidth = 0.7
  ) +
  labs(
    x = "Year",
    y = "Life expectancy",
    caption = "Data: gapminder package",
    title = "Life expectancy over time (within each continent)",
    subtitle = "Ribbon = country-level IQR (25th ... 75th percentile) each year"
  ) +
  theme_minimal() +
  theme(axis.ticks = element_blank()) + 
  scale_y_continuous(breaks = c(40, 50, 60, 70, 80)) +
  scale_x_continuous(
    breaks = c(
      1952, 1957, 1962, 1967, 1972, 1977,
      1982, 1987, 1992, 1997, 2002, 2007
    )
  ) +
  facet_wrap(~ continent, ncol = 2)

ggsave("output/figure_2.pdf", fig2, width = 8, height = 6)