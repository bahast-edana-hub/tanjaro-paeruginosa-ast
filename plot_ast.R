library(readr)
library(dplyr)
library(tidyr)
library(ggplot2)

ast_wide <- read_csv("data/ast_summary.csv", show_col_types = FALSE)
print(ast_wide)

ast_long <- ast_wide %>%
  pivot_longer(
    cols = c(sensitive_pct, intermediate_pct, resistant_pct),
    names_to = "status_raw",
    values_to = "percent"
  ) %>%
  mutate(
    status = recode(
      status_raw,
      sensitive_pct = "Sensitive",
      intermediate_pct = "Intermediate",
      resistant_pct = "Resistant"
    ),
    status = factor(status, levels = c("Resistant", "Intermediate", "Sensitive")),
    antibiotic = factor(antibiotic, levels = c("ATM", "CN", "MEM", "CIP", "LEV"))
  )

dir.create("figures", showWarnings = FALSE)

p <- ggplot(ast_long, aes(x = antibiotic, y = percent, fill = status)) +
  geom_col(width = 0.65, color = "white", linewidth = 0.4) +
  scale_fill_manual(
    values = c(
      "Sensitive" = "#2b8cbe",
      "Intermediate" = "#fdae6b",
      "Resistant" = "#d73027"
    )
  ) +
  labs(
    title = "Antimicrobial Susceptibility of Pseudomonas aeruginosa Isolates",
    subtitle = "Tanjaro River study (n = 20 isolates; Kirby-Bauer disk diffusion, Table 2)",
    x = "Antibiotic",
    y = "Percentage of Isolates (%)",
    fill = "Category"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid.major.x = element_blank(),
    plot.title = element_text(face = "bold")
  )

ggsave("figures/ast_profile.png", plot = p, width = 7, height = 4.5, dpi = 300)
print(p)