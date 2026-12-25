# Screen time and attention span | Osamah Jnidi
# UC San Diego BILD 5 | Simulated observations
# Run from the project folder. See README.md for background and attribution.

library(ggplot2)

observations <- read.csv("screen-time.csv")
stopifnot(
  identical(names(observations), c("screen_hours", "attention_minutes")),
  all(vapply(observations, is.numeric, logical(1))),
  all(is.finite(as.matrix(observations))),
  nrow(observations) > 3,
  all(vapply(observations, sd, numeric(1)) > 0)
)

# Examine each distribution. Use the scatterplot below to check for
# curvature, unusual points and changes in the spread of the observations.
print(summary(observations))
screen_hist <- ggplot(observations, aes(x = screen_hours)) +
  geom_histogram(bins = 15, fill = "#315A81", colour = "white") +
  labs(x = "Daily screen time (hours)", y = "Count") +
  theme_minimal()
attention_hist <- ggplot(observations, aes(x = attention_minutes)) +
  geom_histogram(bins = 15, fill = "#68439F", colour = "white") +
  labs(x = "Attention span (minutes)", y = "Count") +
  theme_minimal()
if (interactive()) {
  print(screen_hist)
  print(attention_hist)
}

# Estimate the linear association and its 95% confidence interval.
result <- cor.test(observations$screen_hours, observations$attention_minutes,
                   method = "pearson", alternative = "two.sided",
                   conf.level = 0.95)
print(result)
p_label <- if (result$p.value < 0.001) {
  "p < 0.001"
} else {
  sprintf("p = %.3f", result$p.value)
}

# Adapted from the original BILD 5 figure. ChatGPT assisted with styling
# and formatting, including the colour palette.
figure <- ggplot(observations,
       aes(x = screen_hours, y = attention_minutes)) +

  geom_point(aes(fill = attention_minutes),
             shape = 21, size = 3.8,
             color = "white", stroke = 0.7,
             alpha = 0.9) +

  geom_rug(sides = "bl", color = "grey40",
           alpha = 0.35) +

  scale_fill_viridis_c(option = "plasma",
                       direction = -1,
                       name = "Attention\nspan (min)") +

  labs(
    title = "Screen Time and Attention Span",
    subtitle = paste0(
      "Pearson's r = ", round(result$estimate, 3),
      " | ", p_label, " | n = ", nrow(observations)
    ),
    x = "Daily Screen Time (hours)",
    y = "Attention Span (minutes)",
    caption = "Each point represents one simulated observation."
  ) +

  theme_minimal(base_size = 14) +

  theme(
    plot.background = element_rect(
      fill = "#EAF0F6", color = NA),
    panel.background = element_rect(
      fill = "#F8FAFC", color = NA),
    panel.border = element_rect(
      color = "#CBD5E1", fill = NA),
    plot.title = element_text(
      face = "bold", size = 22, color = "#183B56"),
    plot.subtitle = element_text(
      size = 13, color = "#526777"),
    axis.title = element_text(
      face = "bold", color = "#183B56"),
    axis.text = element_text(color = "#334155"),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(color = "#DEE5ED"),
    legend.title = element_text(face = "bold"),
    plot.caption = element_text(
      face = "italic", color = "#526777"),
    plot.margin = margin(25, 25, 20, 25)
  )

if (interactive()) print(figure)
ggsave("screen-time.png", plot = figure, width = 7, height = 5,
       units = "in", dpi = 192)
