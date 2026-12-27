# gabaergic-epilepsy-meta-analysis
Reproducible R analysis of medicinal plants and the GABAergic system in animal models of epilepsy (meta-analysis)
# Medicinal Plants and the GABAergic System in Epilepsy: Meta-Analysis

Reproducible analysis code and data for a meta-analysis of medicinal plants and their derivatives in animal models of epilepsy, focusing on the GABAergic system.

[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)
[![R](https://img.shields.io/badge/R-%E2%89%A5%204.3-276DC3.svg)](https://www.r-project.org/)

**Publication:** Mehr, S. R., et al., Soltani, F., et al. (2025). *Phytomedicine Plus*. [DOI](https://doi.org/10.1016/j.phyplu.2025.100937)

---

## Research Question

Do medicinal plants and their derivatives modulate seizure outcomes through the GABAergic system in animal models of epilepsy?

*(Define PICO/PECO here: Population, Intervention, Comparator, Outcomes.)*

## Key Result

<p align="center">
  <img src="figures/forest_plot.png" width="640" alt="Forest plot of pooled effect sizes">
</p>

*One-sentence summary of the main finding, with pooled effect size, 95% CI and heterogeneity (I², tau²).*

## Methods at a Glance

| Step | Detail |
|:--|:--|
| Databases searched | *(e.g., PubMed, Scopus, Web of Science)* |
| Search date | *(date)* |
| Records screened / included | *(n / n)* |
| Effect size | *(e.g., standardized mean difference, Hedges' g)* |
| Model | *(random-effects, REML)* |
| Heterogeneity | Cochran's Q, I², tau² |
| Publication bias | Funnel plot, Egger's test |
| Software | R (`metafor`, `meta`, `tidyverse`) |

The full search strategy is in [`protocol/search_strategy.md`](protocol/search_strategy.md) and the screening flow is in [`figures/prisma_flow.png`](figures/prisma_flow.png).

## Repository Structure

```
.
├── data/
│   ├── raw/                 # extraction sheet as collected
│   ├── processed/           # cleaned data used in analysis
│   └── data_dictionary.md   # definition of every column
├── protocol/
│   ├── search_strategy.md
│   └── inclusion_criteria.md
├── scripts/
│   ├── 01_clean_data.R
│   ├── 02_meta_analysis.R
│   └── 03_figures.R
├── figures/
├── results/
├── renv.lock                # reproducible R environment
├── LICENSE
└── README.md
```

## Reproduce the Analysis

```bash
git clone https://github.com/fereshtehsltn/<repo-name>.git
cd <repo-name>
```

```r
install.packages("renv")
renv::restore()

source("scripts/01_clean_data.R")
source("scripts/02_meta_analysis.R")
source("scripts/03_figures.R")
```

Outputs are written to `results/` and `figures/`.

## Data Availability

Extracted data come from published studies. Full citations of included studies are in [`data/included_studies.csv`](data/included_studies.csv).

## Citation

If you use this work, please cite the publication above.

## Contact

Fereshteh Soltani · [ORCID](https://orcid.org/0000-0002-3952-590X) · [Email](mailto:soltanifereshteh98@gmail.com)

## License

MIT
