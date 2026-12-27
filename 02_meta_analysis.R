# 02_meta_analysis.R
# Random-effects meta-analysis of animal-model studies (standardized mean difference)
# Expected input: data/processed/extracted_data.csv with one row per comparison:
#   study, plant, model, outcome,
#   n_treat, mean_treat, sd_treat,
#   n_ctrl,  mean_ctrl,  sd_ctrl

library(tidyverse)
library(metafor)

set.seed(42)
dir.create("results", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

dat <- read_csv("data/processed/extracted_data.csv", show_col_types = FALSE)

# 1. Effect sizes: Hedges' g
es <- escalc(
  measure = "SMD",
  m1i = mean_treat, sd1i = sd_treat, n1i = n_treat,
  m2i = mean_ctrl,  sd2i = sd_ctrl,  n2i = n_ctrl,
  data = dat
)

# 2. Multilevel random-effects model (several comparisons can come from one study)
fit <- rma.mv(
  yi, vi,
  random = ~ 1 | study / comparison_id,
  data = es,
  method = "REML"
)
print(summary(fit))
capture.output(summary(fit), file = "results/pooled_model.txt")

# 3. Subgroup analysis (e.g., by seizure model)
fit_sub <- rma.mv(
  yi, vi,
  mods = ~ factor(model) - 1,
  random = ~ 1 | study / comparison_id,
  data = es,
  method = "REML"
)
capture.output(summary(fit_sub), file = "results/subgroup_by_model.txt")

# 4. Publication bias
# Egger-type test with the standard error as a moderator
egger <- rma.mv(
  yi, vi,
  mods = ~ sqrt(vi),
  random = ~ 1 | study / comparison_id,
  data = es
)
capture.output(summary(egger), file = "results/egger_test.txt")

# 5. Sensitivity: leave-one-study-out (simple random-effects model)
fit_simple <- rma(yi, vi, data = es, method = "REML")
loo <- leave1out(fit_simple)
write_csv(as_tibble(loo), "results/leave_one_out.csv")

# 6. Figures
png("figures/forest_plot.png", width = 2000, height = 1600, res = 200)
forest(fit_simple, slab = es$study, xlab = "Standardized mean difference (Hedges' g)")
dev.off()

png("figures/funnel_plot.png", width = 1400, height = 1200, res = 200)
funnel(fit_simple)
dev.off()

sessionInfo()
