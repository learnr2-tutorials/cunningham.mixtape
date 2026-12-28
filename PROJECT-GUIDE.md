# Project guide: cunningham.mixtape

`cunningham.mixtape` is a learnr2 tutorial package with one tutorial per
chapter of *Causal Inference: The Mixtape* by Scott Cunningham, from
Chapter 3 on, following the second edition that the author is writing
online as *Causal Inference: The Remix*. It covers causal inference:
potential outcomes and randomization, directed acyclic graphs, matching
and unconfoundedness, regression discontinuity, instrumental variables,
panel data, difference-in-differences, and synthetic control.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored, as is `PLAN.md`, the chapter-by-chapter plan. When a
lesson learned here applies to every collection, fix it in
making-tutorials, not here.

## The source

**[*Causal Inference: The Remix*](https://mixtape.scunning.com)** by
Scott Cunningham, the second edition of *Causal Inference: The Mixtape*
(Yale University Press, 2021).

- **Two editions.** <https://mixtape.scunning.com> now serves the second
  edition, a work in progress (its home page says so, and its title is
  *The Remix*). The first edition stays online at
  <https://mixtape-1ed.netlify.app>. The second edition reorders and
  rewrites the chapters: it drops the first edition’s *Probability and
  Regression Review* (the author says its regression material moved into
  the Unconfoundedness chapter), puts potential outcomes before DAGs,
  adds a history chapter and a chapter on complex
  difference-in-differences designs, and gives Python code beside the R
  and Stata. We follow the second edition, because it is what the book’s
  address shows, and link its chapter pages. Because it is still
  changing, re-download a chapter before writing or revising its
  tutorial and check that the numbering and section titles below still
  hold.
- **Working copy.** The site is a Quarto book with one HTML page per
  chapter. Download each page, outside the package, to
  `../sources/cunningham.mixtape/site/` (or any folder of your own), and
  reduce it to text with
  `python3 -I tools/page2txt.py <page.html> <chapter.txt>`. The text
  keeps the prose and the book’s code. Check equations and figures
  against the page itself.
- **Code and data.** The book’s code is printed in each chapter, in R,
  Stata, and Python. The data live in
  <https://github.com/scunning1975/mixtape> (Stata `.dta` files, read
  with **haven**), and many are in the CRAN package **causaldata**,
  which is easier to use: prefer it wherever it has the dataset. The R
  regressions use **fixest**, which we follow.

Chapter by chapter (every link points to the second edition):

| Ch | Chapter page | Edition | Tutorial |
|----|----|----|----|
| 1 | [Foundational Ideas in Causal Inference](https://mixtape.scunning.com/01-Introduction.html) (preface to the new edition) | 2nd | none: no data, see departures |
| 2 | [Which Causal Inference?](https://mixtape.scunning.com/02-Which_Causal_Inference.html) (history) | 2nd | none: no data, see departures |
| 3 | [Potential Outcomes and Randomization](https://mixtape.scunning.com/03-Potential_Outcomes_and_Randomization.html) | 2nd | `potential-outcomes` |
| 4 | [Directed Acyclic Graphs](https://mixtape.scunning.com/04-Directed_Acyclical_Graphs.html) | 2nd | `directed-acyclic-graphs` |
| 5 | [Unconfoundedness](https://mixtape.scunning.com/05-Causal_Cross_Sectional_Designs.html) | 2nd | `unconfoundedness` |
| 6 | [Regression Discontinuity](https://mixtape.scunning.com/06-Regression_Discontinuity.html) | 2nd | `regression-discontinuity` |
| 7 | [Instrumental Variables](https://mixtape.scunning.com/07-Instrumental_Variables.html) | 2nd | `instrumental-variables` |
| 8 | [Causal Panel Designs](https://mixtape.scunning.com/08-Panel_Data.html) | 2nd | `panel-data` |
| 9 | [Difference-in-Differences Fundamentals](https://mixtape.scunning.com/09-Difference_in_Differences.html) | 2nd | `difference-in-differences` |
| 10 | [Complex Diff-in-Diff Designs](https://mixtape.scunning.com/10-Complex_Diff_in_Diff.html) | 2nd | `complex-diff-in-diff` |
| 11 | [Synthetic Control](https://mixtape.scunning.com/11-Synthetic_Control.html) | 2nd | `synthetic-control` |

**License: none stated.** No page of either edition’s site (home,
chapters, acknowledgements, errata) carries a license, a copyright
notice, or a statement about reuse, so the text is treated as all rights
reserved. The data repository has an MIT-style `LICENSE` file
(“Copyright (c) \[2020\] \[Anthony Scott Cunningham\]”), which GitHub
does not recognize (it reports NOASSERTION); it covers the data files
and scripts there, not the book. **causaldata** is MIT licensed.

**The guide’s *restate* rules apply** (§7, *The source’s license*).
Restate each chapter’s points in our own words. Copy no sentences, no
code, and no figures. The book’s printed code is part of its text, so we
write our own; the numbers in a simulation (seeds, sizes, coefficients)
are facts and may be reused. A short quotation, in quotation marks and
attributed, is fine where the exact wording matters, but use it rarely.
There is no acknowledgment paragraph: the Introduction’s first sentence
links the chapter page and the book, and the Summary repeats it. The
tests check that every tutorial links `mixtape.scunning.com`.

Check every tutorial with
`python3 -I tools/overlap.py <tutorial.qmd> <chapter.txt>`, where
`<chapter.txt>` comes from `tools/page2txt.py`. It lists every run of
eight or more words the tutorial shares with the chapter, skipping code,
LaTeX, and italic titles of cited works. Every run it marks `COPIED`
must be rewritten. All nine tutorials were checked this way.

## What this package sets

- **Reference tutorial:** `inst/tutorials/potential-outcomes/`. Copy its
  patterns.
- **Ordering** is the chapter number (`ordering: 3` for Chapter 3), so
  the first tutorial has ordering 3. A chapter split into two tutorials
  would take the next free numbers and shift the rest, so decide any
  split before writing later chapters (see `PLAN.md`).
- **Students arrive** having done the *Whole game* tutorials of
  [**wickham.r4ds**](https://github.com/learnr2-tutorials/wickham.r4ds)
  (Chapters 1 to 8) and the regression tutorials of
  [**ismay.moderndive**](https://github.com/learnr2-tutorials/ismay.moderndive),
  or the equivalent.
- **Language and versions.** R, with `{r}` chunks and a student file
  `analysis.qmd`. Written and checked with R 4.5.3, learnr2 0.2.0.9006,
  tidyverse 2.0.0 (dplyr 1.2.1, ggplot2 4.0.2), fixest 0.14.2,
  causaldata 0.1.4, dagitty 0.3.4, ggdag 0.2.13, and scales 1.4.0.
- **Packages.** Follow the book’s R code, updated to current packages:
  **fixest** for every regression (`feols()`, and `etable()` to compare
  models side by side), **causaldata** for data, **dagitty** and
  **ggdag** for causal diagrams, and later **rdrobust** and
  **rddensity** (regression discontinuity), **did** and **bacondecomp**
  (staggered difference-in-differences), **MatchIt** (matching), and
  **Synth** (synthetic control); **binsreg** is only mentioned in a
  drop. Use the tidyverse for data and plots, not the book’s base-R
  idioms.
- **Regression output.** Print the `feols()` object or an `etable()` of
  several, as the book’s R code does, rather than `broom` tables. Use
  heteroskedasticity-robust standard errors (`vcov = "hetero"`) where
  the book uses robust ones, and cluster where the design does
  (`cluster = ~villnum` in the HIV experiment). Answers do not round
  fixest output, so drops quote it as printed.
- **Data** comes from **causaldata** where it has the dataset; students
  read its help page once
  ([`?causaldata::thornton_hiv`](https://rdrr.io/pkg/causaldata/man/thornton_hiv.html)).
  A dataset found only in the book’s repository is saved in the
  tutorial’s `data/` (as CSV, trimmed to the columns used if large),
  with its source and license in `data/README.txt` and a line in
  `inst/COPYRIGHTS`. Two tutorials ship data: `instrumental-variables`
  (`fulton.csv`) and `regression-discontinuity` (`hansen_dwi.csv.gz`).
- **Simulations.** The chapters lean on simulations with made-up
  numbers; we use them as the chapter does. Each is made in its own data
  chunk, the prompt gives the seed, the size, the equations, and the
  order of the draws, and the chunk ends with “The rest of this section
  uses `<name>`. If your numbers differ from ours, replace your code
  with ours.” Use the seed in the book’s R code. Our numbers differ from
  the book’s tables, which come from Stata, so drops quote only our
  output.
- **Random numbers.** Set a seed in every answer chunk that simulates,
  samples, or shuffles, and give it in the prompt. Where the book’s R
  code sets none (the HIV randomization inference), use the Python
  code’s seed (2024).
- **Render time.** Every answer chunk runs in a few seconds.
  Randomization inference uses 1,000 shuffles, as the book does.
- **Plot finishing.** A topic ends on a rough plot, then a finished one:
  title, subtitle with the main finding, axis labels, a caption naming
  the source (“Source: Thornton (2008), via the causaldata package” or
  “Source: simulation of 10,000 people from Cunningham, Causal
  Inference: The Remix, Chapter 4”), and `theme_minimal()`. A density
  plot drops the meaningless y-axis. A causal diagram is drawn with
  `ggdag()` and `theme_dag()` and is not “finished” further; it is
  submitted as a screenshot, but it is not the topic’s last plot.
- **Causal diagrams.** Build them with `dagitty('dag { ... }')`, giving
  every node a `pos=` coordinate, because ggdag’s default layout is
  random and students’ pictures would differ. dagitty draws larger y
  values higher on the page. Mark unobserved nodes `[latent]`.
- **The book’s exercises** are not ours (guide §7, *Not its exercises*),
  but its worked data exercises (NSW, DUI, Card) are the chapter’s
  examples and may be used.

## Patterns from the reference tutorial

- **Book link.** The Introduction’s first sentence is:
  `This tutorial covers [Chapter N: Title](https://mixtape.scunning.com/<page>.html) from [*Causal Inference: The Remix*](https://mixtape.scunning.com), the second edition of *Causal Inference: The Mixtape*, by Scott Cunningham.`
  The Summary repeats it in the past tense. The chapter title is the one
  on the chapter page; Chapter 4’s page file says “Acyclical”, but its
  title says “Acyclic”.
- **Libraries.** One Introduction chunk loads the tidyverse, **fixest**,
  and the chapter’s other packages, with `#| message: false`; each
  package’s first mention links its site or CRAN page.
- **Help pages.** One exercise per causaldata dataset: copy and paste
  the Description and Source. The drop adds what the page leaves out.
  causaldata’s `thornton_hiv` labels `tinc` as kwacha, but its values (0
  to 2.84) are dollars, and the tutorial says so.
- **Notation.** Drops carry the book’s notation in LaTeX, tied to the
  student’s own output: $`Y^1_i`$, $`Y^0_i`$, $`D_i`$, $`\delta_i`$,
  ATE, ATT, ATU, SDO, and $`(Y^1, Y^0) \perp\!\!\!\perp D`$.
- **One working chunk per topic,** replaced exercise by exercise, with a
  new chunk for a simulated dataset, a causal diagram, or a model that
  later exercises reuse.
- **Topic order.** Make or print the data, explore, estimate, compare,
  rough plot, finished plot, voice question, and a commit where the
  topic is long.
- **Voice questions:** three per tutorial
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`):
  “Describe what this graphic shows.” after each topic’s finished plot,
  and one “In your own words, what is …?” on a recent drop (selection
  bias, a collider). The Introduction tells students to open the
  tutorial in Chrome or Edge.
- **Labels.** `## Student Information` (`student-information-1`) and
  `your-answers-1/2`.

## Discoveries already made

A tutorial must end its topics on findings not listed here. Only
Chapters 3 and 4 are recorded; the findings of Chapters 5 to 11 are in
their tutorials’ drops.

- **Chapter 3.** Perfect Doctor (seed 20200403, 100,000 patients): ATE
  0.585 years, 54.1% of patients helped, ATT 4.72, ATU -4.28, SDO 0.226,
  selection bias -4.50, heterogeneity bias 4.14. Bad Doctor (first
  50,000 ventilated): selection bias 0.0337, SDO 0.600. Thornton HIV:
  2,834 people with known incentive and outcome; 78.9% with an incentive
  learned their result against 33.9% without, a gap of 0.452 (clustered
  SE 0.0227); 1,000 shuffles (seed 2024) never exceed 0.070 in absolute
  value, so p = 0.
- **Chapter 4.** College (seed 1000, 10,000 people): no controls 2.760,
  parental education 2.396, income 2.000, both 1.998, background and
  parental education 2.504, against a true 2; the only adjustment set is
  {I}. Movie stars (seed 3444, 2,500 people, top 15% by beauty plus
  talent): 375 stars, cutoff 1.39, correlation -0.0188 overall, -0.238
  among non-stars, -0.672 among stars; talent coefficient -0.0188 alone
  and -0.2886 controlling for stardom. Discrimination (seed 123, 10,000
  people): female coefficient -3.066 alone, +0.5866 controlling for
  occupation, -1.050 adding ability.

## Packages in Suggests

DESCRIPTION’s `Suggests` now lists every package the nine tutorials use,
and no others: **bacondecomp** (Chapter 10, the Bacon decomposition),
**causaldata** (Chapters 3, 5, 7, 8, 9, and 11), **dagitty** and
**ggdag** (Chapter 4), **did** (Chapter 10, Callaway and Sant’Anna),
**fixest** (every tutorial but Chapter 11), **MatchIt** (Chapter 5,
matching), **rddensity** and **rdrobust** (Chapter 6), **scales**
(Chapters 3, 5, 6, 7, and 11, for axis labels), **Synth** (Chapter 11),
and **tidyverse** (all nine), besides **knitr**, **quarto**, and
**testthat** for the package itself. The versions of the six new
packages were not recorded when the tutorials were written; record them
in *Language and versions* the next time the tutorials are checked with
them installed.

## Departures from the guide

Record any departure here: name the rule, say what this package does
instead, and why. Mark a known gap that is not yet fixed *not yet done*.

- **No tutorials for Chapters 1 and 2** (guide: one tutorial per
  chapter). Chapter 1 is a preface describing what is new in the second
  edition, and Chapter 2 tells the history of design-based causal
  inference; neither has data, code, or a worked example. Their main
  points (the experimental statisticians and the Princeton labor
  economists as the field’s two traditions, SUTVA) appear in the
  knowledge drops of `potential-outcomes`. The first edition’s
  *Probability and Regression Review* has no second-edition page; a
  tutorial on it, linked to the first edition, is possible but not
  planned (*to be confirmed*).
- **Orderings start at 3,** matching the chapter numbers.
- **Tutorials follow an edition in progress.** Chapter pages may change
  after a tutorial is written; re-check the link and the chapter’s
  section titles when revising.
- **The book’s Stata numbers are not ours.** R and Stata draw different
  random numbers from the same seed, so simulated results differ from
  the book’s tables; drops never quote the book’s numbers.
- **Chapter 8 uses
  [`causaldata::adult_services`](https://rdrr.io/pkg/causaldata/man/adult_services.html)
  with 8 regressors,** not the book’s 25, and ships no data file.
- **Chapter 10 runs the Bacon decomposition on cohort-by-year means**
  rather than on every firm, for speed.
- **Chapter 11’s placebo loop uses lagged outcomes only, with equal
  weights,** rather than fitting importance weights for every placebo,
  so its p-value (7 of 51, 0.137) differs from the book’s.
- **Chapter 6 ships Hansen’s data as a gzip CSV with six columns**
  (`bac1`, `recidivism`, `male`, `white`, `aged`, `acc`) instead of the
  12-column `.dta`.
