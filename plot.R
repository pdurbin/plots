library(ggplot2)

release_dates <- as.Date(c(
  "2026-03-31",
  "2026-06-30",
  "2026-09-30",
  "2026-12-31",
  "2027-03-31",
  "2027-06-30"
))

release_data <- data.frame(
  release_date = release_dates,
  release_label = format(release_dates, "%b %d, %Y"),
  release_label_y = 1.008
)

sprint_data <- data.frame(
  sprint_date = seq(
    as.Date("2026-01-01"),
    as.Date("2027-06-30"),
    by = "2 weeks"
  ),
  sprint_y = 0.98
)

month_lines <- data.frame(
  month_date = c(
    seq(
      as.Date("2026-01-01"),
      as.Date("2027-06-01"),
      by = "1 month"
    ),
    as.Date("2027-06-30")
  )
)

plot <- ggplot(release_data, aes(x = release_date, y = 1)) +
  geom_segment(
    data = month_lines,
    aes(x = month_date, xend = month_date, y = 0.97, yend = 1),
    linewidth = 0.35,
    color = "#D9D9D9",
    inherit.aes = FALSE
  ) +
  geom_line(
    aes(group = 1),
    linewidth = 1.1,
    color = "#4C78A8"
  ) +
  geom_point(
    data = sprint_data,
    aes(x = sprint_date, y = sprint_y),
    size = 1.8,
    color = "#72B7B2",
    inherit.aes = FALSE
  ) +
  geom_point(
    size = 4,
    color = "#F58518"
  ) +
  geom_text(
    aes(y = release_label_y, label = release_label),
    vjust = 0,
    size = 4
  ) +
  scale_x_date(
    breaks = as.Date(c("2026-01-01", "2027-01-01")),
    date_labels = "%b\n%Y",
    limits = as.Date(c("2026-01-01", "2027-07-20"))
  ) +
  scale_y_continuous(NULL, breaks = NULL, limits = c(0.97, 1.02)) +
  labs(
    title = "Software Release Cycle",
    subtitle = "Quarterly releases with two-week sprints",
    x = NULL
  ) +
  theme_minimal(base_size = 14) +
  theme(
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    axis.text.x = element_text(color = "#333333"),
    plot.title = element_text(face = "bold"),
    plot.subtitle = element_text(color = "#555555")
  )

ggsave(
  filename = "software-release-cycle.png",
  plot = plot,
  width = 8.4,
  height = 2.25,
  dpi = 150
)
