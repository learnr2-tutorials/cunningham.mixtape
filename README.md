<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Causal Inference: The Mixtape Tutorials

<!-- badges: start -->
[![R build status](https://github.com/learnr2-tutorials/cunningham.mixtape/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/cunningham.mixtape/actions)
<!-- badges: end -->

Package website: <https://learnr2-tutorials.github.io/cunningham.mixtape/>

## About this package

**cunningham.mixtape** is a collection of tutorials, one per chapter, accompanying *Causal Inference: The Mixtape* by Scott Cunningham (Yale University Press, 2021). The tutorials follow the second edition, which the author is writing online as [*Causal Inference: The Remix*](https://mixtape.scunning.com), and link its chapter pages. Students work through each chapter's ideas in R, using AI to build an analysis in their own Quarto document. Built with **[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a Quarto document rendered to a static web page.

The book's text carries no license, so the tutorials restate its ideas in their own words and copy no text, code, or figures from it. The whole package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/cunningham.mixtape", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials use. Rendering a tutorial requires the [Quarto CLI](https://quarto.org/docs/get-started/). The tutorials assume students have done the *Whole game* tutorials of [**wickham.r4ds**](https://github.com/learnr2-tutorials/wickham.r4ds) (Chapters 1 to 8) and the regression tutorials of [**ismay.moderndive**](https://github.com/learnr2-tutorials/ismay.moderndive), or the equivalent.

## Suggested paths

The book's chapters build on each other, so the tutorials are best done in order. There is one tutorial per chapter from Chapter 3 on. Chapters 1 and 2, the preface to the new edition and a history of causal inference, have no data, and their main points appear in the Chapter 3 tutorial.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials extension for VS Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with `learnr2::run_tutorial()`, providing the short name of the tutorial and the package name.

```
learnr2::run_tutorial(name = "potential-outcomes",
                     package = "cunningham.mixtape")
```

The tutorials are being written, one per chapter, in the book's order. Each is listed here when it is added.

- *Potential Outcomes and Randomization* ("potential-outcomes"). Chapter 3: potential outcomes, the ATE, ATT and ATU, selection bias, randomization, and randomization inference. The hospital topic finds that a doctor who knows each patient's potential outcomes, and ventilates those who gain, makes ventilators look worth 0.226 years when their average effect is 0.585, while a doctor who ignores his patients and ventilates the first 50,000 gets 0.600. The Malawi topic finds that a small cash incentive raised the share of people who learned their HIV test results from 33.9% to 78.9%, and that none of 1,000 random reassignments comes within 38 points of that gap. <!-- 3 -->
- *Directed Acyclic Graphs* ("directed-acyclic-graphs"). Chapter 4: causal diagrams, backdoor paths, the backdoor criterion, and collider bias. The schooling topic finds that, of five sets of controls, only the two that include family income recover the true effect of college on earnings, while no controls gives 2.76 instead of 2. The collider topic finds that beauty and talent, unrelated overall (r = -0.019), have a correlation of -0.672 among the 375 movie stars, and that controlling for occupation turns a wage gap against women of 3.07 into a gap of 0.59 in their favor. <!-- 4 -->
