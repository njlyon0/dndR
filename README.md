
<img src="man/figures/dndR_hex.png" align = "right" width = "15%" />

# `dndR`: Dungeons & Dragons Functions for Players and Dungeon Masters

<!-- badges: start -->
[![R-CMD-check](https://github.com/njlyon0/dndR/workflows/R-CMD-check/badge.svg)](https://github.com/njlyon0/dndR/actions)
[![](https://cranlogs.r-pkg.org/badges/dndR)](https://cran.r-project.org/package=dndR)
![GitHub issues](https://img.shields.io/github/issues-raw/njlyon0/dndR)
![GitHub pull requests](https://img.shields.io/github/issues-pr/njlyon0/dndR)
<!-- badges: end -->

`dndR` provides Dungeons & Dragons (mostly Fifth Edition a.k.a. "5e") R functions for players and dungeon masaters. For specifics, see: [njlyon0.github.io/dndR](https://njlyon0.github.io/dndR/).

## Installation

You can install the development version of `dndR` from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("njlyon0/dndR")
```

## Contributing to `dndR`

As of `v3.1.2`, I use AI to ensure that unit tests have full coverage and to diagnose particularly pernicious bugs. If you want to contribute to this package, **please review the [contributing guidelines](https://github.com/njlyon0/dndR/blob/main/CONTRIBUTING.md) and be sure to declare your AI use as directed there.**

### Package Contributors

- [Tim Schatto-Eckrodt](https://kudusch.de/) contributed the `party_diagram` function
- [Humberto Nappo](https://orcid.org/0000-0001-7810-1635) contributed the idea for the `pc_level_calc` function
- [Billy Mitchell](https://wj-mitchell.github.io/) contributed the vectors of names used to expand the `npc_creator` function
