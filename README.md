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

The book suggests no particular path. Its chapters build on each other, so the tutorials are best done in order. There is one tutorial per chapter from Chapter 3 on. Chapters 1 and 2, the preface to the new edition and a history of causal inference, have no data, and their main points appear in the Chapter 3 tutorial.

A course that cannot do all nine can follow the dependencies:

- **Everyone starts with Chapter 3, `potential-outcomes`.** It defines potential outcomes, the ATE and ATT, the simple difference in means, and selection bias, which every later tutorial uses, and `unconfoundedness` refers back to it by name.
- **`directed-acyclic-graphs` (Chapter 4)** gives the language of confounders and colliders behind the designs that follow. Its notation is not needed to run any later tutorial, so a course that cares only about estimators can skip it.
- **`regression-discontinuity` (Chapter 6) and `instrumental-variables` (Chapter 7)** each need only Chapter 3, and can be done in either order. `unconfoundedness` (Chapter 5) also needs only Chapter 3, and is the natural bridge from experiments to observational data.
- **The panel sequence is `panel-data` (Chapter 8), then `difference-in-differences` (Chapter 9), then `complex-diff-in-diff` (Chapter 10).** Chapter 8 explains the fixed effects that Chapter 9's regressions use, and Chapter 10 extends Chapter 9's parallel trends, event studies, and two-way fixed effects, so it should not be done without it.
- **`synthetic-control` (Chapter 11)** compares itself with difference-in-differences throughout, so students should have done Chapter 9 first.

A one-semester course on research designs might take Chapters 3, 5, 7, 9, and 11 (the experiment, selection on observables, an instrument, a difference-in-differences, and a synthetic control), and add Chapters 4, 6, 8, and 10 if time allows.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials extension for VS Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with `learnr2::run_tutorial()`, providing the short name of the tutorial and the package name.

```
learnr2::run_tutorial(name = "potential-outcomes",
                     package = "cunningham.mixtape")
```

There is one tutorial for each chapter from 3 to 11, in the book's order. Each entry links its chapter in the second edition.

- *Potential Outcomes and Randomization* ("potential-outcomes"). [Chapter 3](https://mixtape.scunning.com/03-Potential_Outcomes_and_Randomization.html): potential outcomes, the ATE, ATT and ATU, selection bias, randomization, and randomization inference. The hospital topic finds that a doctor who knows each patient's potential outcomes, and ventilates those who gain, makes ventilators look worth 0.226 years when their average effect is 0.585, while a doctor who ignores his patients and ventilates the first 50,000 gets 0.600. The Malawi topic finds that a small cash incentive raised the share of people who learned their HIV test results from 33.9% to 78.9%, and that none of 1,000 random reassignments comes within 38 points of that gap. <!-- 3 -->
- *Directed Acyclic Graphs* ("directed-acyclic-graphs"). [Chapter 4](https://mixtape.scunning.com/04-Directed_Acyclical_Graphs.html): causal diagrams, backdoor paths, the backdoor criterion, and collider bias. The schooling topic finds that, of five sets of controls, only the two that include family income recover the true effect of college on earnings, while no controls gives 2.76 instead of 2. The collider topic finds that beauty and talent, unrelated overall (r = -0.019), have a correlation of -0.672 among the 375 movie stars, and that controlling for occupation turns a wage gap against women of 3.07 into a gap of 0.59 in their favor. <!-- 4 -->
- *Unconfoundedness* ("unconfoundedness"). [Chapter 5](https://mixtape.scunning.com/05-Causal_Cross_Sectional_Designs.html): subclassification, confounders and common support, propensity scores, inverse probability weighting, and matching. The Titanic topic finds that 62.5% of first-class passengers survived against 27.1% of everyone else, a gap of 35.4 points that stratifying by age and sex pulls down toward the men's 13.7. The job-training topic finds that the trainees were younger, poorer, and far more often Black than the survey men they are compared with, which is why the raw earnings gap cannot be read as the effect of training. <!-- 5 -->
- *Regression Discontinuity* ("regression-discontinuity"). [Chapter 6](https://mixtape.scunning.com/06-Regression_Discontinuity.html): the sharp design, density and covariate balance tests, local linear regression, bandwidths, and robust inference. The design topic finds no sign that drivers sort across the 0.08 blood alcohol cutoff (density test p = 0.7855) and no jump in age, sex, race, or accidents. The estimation topic finds that recidivism falls by about 2 points at the cutoff (robust bias-corrected interval -0.032 to -0.006), while a quadratic fit halves the estimate and makes it insignificant. <!-- 6 -->
- *Instrumental Variables* ("instrumental-variables"). [Chapter 7](https://mixtape.scunning.com/07-Instrumental_Variables.html): the Wald estimator, two stage least squares, compliers and the LATE, weak instruments, and Anderson-Rubin inference. The college topic finds an instrumental variables return to a year of school of 0.1881, against 0.0738 from least squares, and that adding controls cuts the effective F from 60.4 to 17.5. The fish topic finds that storms make demand elastic, -1.119, and that the Anderson-Rubin test with stormy weather rejects every elasticity outside about -2.26 to -0.32 while mixed weather rejects none. <!-- 7 -->
- *Causal Panel Designs* ("panel-data"). [Chapter 8](https://mixtape.scunning.com/08-Panel_Data.html): panel data, pooled OLS, fixed effects, the within transformation, and clustered standard errors. The first topic finds that pooled OLS sees no premium for unprotected sex, 0.0064, while provider fixed effects raise it to 0.0459 and shrink the hotel premium from 0.1446 to 0.0572. The second finds that demeaning every variable by hand reproduces the fixed-effects slopes to every digit. <!-- 8 -->
- *Difference-in-Differences Fundamentals* ("difference-in-differences"). [Chapter 9](https://mixtape.scunning.com/09-Difference_in_Differences.html): the four averages and three subtractions, parallel trends, no anticipation, event studies, and falsification tests. The simulated firms topic finds that the 2 x 2 estimate, 9.986, equals the interaction coefficient and misses the true effect of 10 by the non-parallel trends bias, and that the estimate collapses to 0.037 when the baseline is already treated. The castle doctrine topic finds that homicide in the adopting states rose about 7% more than elsewhere, with a standard error larger than the estimate. <!-- 9 -->
- *Complex Diff-in-Diff Designs* ("complex-diff-in-diff"). [Chapter 10](https://mixtape.scunning.com/10-Complex_Diff_in_Diff.html): triple differences, staggered adoption, two-way fixed effects, the Bacon decomposition, and the Callaway and Sant'Anna estimator. The triple-difference topic finds that a double difference of -7,516 misses by about 2,500 because parallel trends fail, and that a placebo group lets the three-way interaction recover the true -5,000. The staggered topic finds that two-way fixed effects can go negative when every true effect is positive, while Callaway and Sant'Anna's overall effect of 68.3 matches the true average over the cohort-years it can estimate. <!-- 10 -->
- *Synthetic Control* ("synthetic-control"). [Chapter 11](https://mixtape.scunning.com/11-Synthetic_Control.html): donor weights, the importance matrix, the synthetic control, and in-space placebo inference. The first topic builds a synthetic Texas from weighted donor states to estimate the effect of the 1993 prison expansion. The placebo topic finds that Texas's post- to pre-treatment RMSPE ratio of 26.6 ranks 7th of 51, an exact p-value of 0.137, so the verdict depends on the specification as well as the data. <!-- 11 -->
