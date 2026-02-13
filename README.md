# ecn372_hw1

Scripts for ECN372 Homework 1 by Sasha Skinner using `tidyverse` packages to generate graphical outputs. Code is written using Prof. Gio's lecture repos as templates.

## Structure
- `scripts/`: runnable script(s)
    - `clean_data.R`: creates an output directory and uses the `dplyr` package to prep the sections of the `gapminder` dataset needed for figure 1 and figure 2.
    - `gen_graphs`: uses `ggplot2` commands and the filtered `gapminder` datasets to recreate figure 1 and figure 2 and produce an output that loads automatically into the output directory.
- `src/`: helpers (e.g. package install/load, custom functions)
    - `package_install.R`: Installs and loads all packages automatically.
- `output/`: generated CSVs (directory is generated at first run)

## Run
Run the following line in the bash/zsh terminal from the repo root:

```bash
Rscript scripts/gen_graphs.R
```

## Explanation of thought processes
My thought process for figure one was initially to use the `filter()` function from dplyr to filter gapminder to solely the year 2007. I did this in the `clean_data.R` script. I then used the `ggplot()` function to generate a basic graph with the GDP per capita per country. This was also done using `aes()`, `geom_point()`, and `geom_smooth()` to generate trend lines using OLS. I ran into a few problems with my initial image. Firstly, my graph was not grouped by continent, and secondly, it did not have a title, subtitle, or legends like the image I was looking to replicate. I used the Cursor AI to help with the legend, but was able to figure out the `title()` and `subtitle()` functions by myself. I was able to group the continents by setting them as the color under `aes()` and adding separate `geom_smooth()` lines under my intitial code. From there, it was just adjusting scaling and aesthetics to get everything to look more like the initial graph.

For figure 2, I knew that I would need to filter the dataset in `clean_data.R` using dplyr again but would need all years between 1952 and 2007. I recruited Cursor Chat to helping me generate the 25th and 75th percentiles as well as the mean and medians because those were the principal metrics in the graphs. I then took to `gen_graphs.R` again and used the `ggplot()` functions `geom_ribbon()` for the graphs and `geom_line()` for the line. I initially only generated one graph, so I asked Cursor Chat to help me again. It just set the group = continent, which was a very easy fix. Then I finished the labels with `labs()` again and finished the figure.