# Screen time and attention span

**Osamah Jnidi** · Human Biology, UC San Diego · BILD 5, Fall 2026

How does daily screen time relate to attention span in a simulated sample of adults? I used R and ggplot2 to explore 150 observations. Longer screen time tended to coincide with shorter attention spans, with considerable variation at any given level of screen use.

![Scatterplot of 150 simulated observations showing a moderate downward trend in attention span as daily screen time increases.](screen-time.png)

## What the analysis shows

A two-sided Pearson correlation test gave **r = −0.463** with a 95% confidence interval of **−0.581 to −0.327** and a p-value of **2.36 × 10⁻⁹**. The association is moderate. For example, the points around six hours of screen time span a wide range of attention scores.

These are simulated course data. The result describes the pattern in this dataset only. It cannot establish that screen use causes changes in attention or predict how an individual would respond to less screen time.

## Reproduce the analysis

1. Download the project and open its folder in RStudio, or set that folder as your working directory in R.
2. Install ggplot2 once if needed with `install.packages("ggplot2")`.
3. Run `source("analysis.R")` in the R console.

The [R script](analysis.R) checks the two numeric columns, prints summary statistics, runs the correlation test and saves the scatterplot as `screen-time.png`. In an interactive session, it also displays both histograms and the scatterplot. From a terminal with R installed, run `Rscript analysis.R`.

## Data and credits

Each row in [screen-time.csv](screen-time.csv) pairs daily screen time in hours (`screen_hours`) with attention span in minutes (`attention_minutes`). I used all 150 simulated pairs. The portfolio copy removes the row index and renames the columns for readability.

The research question was inspired by [Montagni, Guichard and Kurth (2016), BMJ Open](https://doi.org/10.1136/bmjopen-2015-009089). The data were provided for the course simulation and are independent of that study.

This portfolio version adapts my BILD 5 R Markdown project. [ChatGPT](https://chatgpt.com/) assisted with R code, figure formatting, and preparation of the standalone script and README. The included figure comes from the original report.
