# Plan: cunningham.mixtape

One tutorial per chapter of *Causal Inference: The Remix*
(<https://mixtape.scunning.com>, the second edition of *Causal
Inference: The Mixtape*, a work in progress), from Chapter 3 on.
Ordering is the chapter number. Every chapter link points to the second
edition. `causaldata` means the CRAN package; `repo` means
<https://github.com/scunning1975/mixtape> (file sizes from GitHub).

**What happens to Chapters 1 and 2.** Chapter 1, *Foundational Ideas in
Causal Inference*, is a preface on what is new in the second edition,
and Chapter 2, *Which Causal Inference?*, is a history of the field.
Neither has data, code, or a worked example, so neither gets a tutorial;
their main points (the two traditions, SUTVA) are knowledge drops in
`potential-outcomes`. The first edition’s *Probability and Regression
Review* no longer exists in the second edition (its regression material
moved into Chapter 5); a tutorial on it, linked to the first edition at
<https://mixtape-1ed.netlify.app/>, is an option to confirm, not part of
this plan.

| Ord | Slug | Title | Chapter | Topic 1: worked example (source) | Topic 2: worked example (source) | Status |
|----|----|----|----|----|----|----|
| 3 | `potential-outcomes` | Potential Outcomes and Randomization | [Ch 3](https://mixtape.scunning.com/03-Potential_Outcomes_and_Randomization.html) | Perfect and bad doctors: ATE, ATT, ATU, and the decomposition of the simple difference in means (simulation, seed 20200403, from the chapter) | Learning HIV status: the incentive experiment and randomization inference ([`causaldata::thornton_hiv`](https://rdrr.io/pkg/causaldata/man/thornton_hiv.html)) | done |
| 4 | `directed-acyclic-graphs` | Directed Acyclic Graphs | [Ch 4](https://mixtape.scunning.com/04-Directed_Acyclical_Graphs.html) | Backdoor paths: the college-and-earnings DAG, adjustment sets, five sets of controls (dagitty, ggdag; simulation, seed 1000) | Collider bias: movie stars and discrimination (simulations, seeds 3444 and 123) | done |
| 5 | `unconfoundedness` | Unconfoundedness | [Ch 5](https://mixtape.scunning.com/05-Causal_Cross_Sectional_Designs.html) | Subclassification: first-class passage and survival on the Titanic, stratified by age and sex, with ATE and ATT weights ([`causaldata::titanic`](https://rdrr.io/pkg/causaldata/man/titanic.html)) | Matching and propensity scores: the NSW experimental benchmark against CPS controls, logit propensity scores, trimming, inverse probability weights, nearest-neighbor matching ([`causaldata::nsw_mixtape`](https://rdrr.io/pkg/causaldata/man/nsw_mixtape.html), [`causaldata::cps_mixtape`](https://rdrr.io/pkg/causaldata/man/cps_mixtape.html); MatchIt) | done |
| 6 | `regression-discontinuity` | Regression Discontinuity | [Ch 6](https://mixtape.scunning.com/06-Regression_Discontinuity.html) | Checking the design: the 0.08 blood-alcohol cutoff, heaping, the density test, covariate balance (`hansen_dwi.dta`, 9.5 MB, from Cunningham’s causal-inference-class repo; rddensity) | Estimating the jump in recidivism: local linear fits, bandwidths, binned plots (same data; rdrobust, binsreg) | done |
| 7 | `instrumental-variables` | Instrumental Variables | [Ch 7](https://mixtape.scunning.com/07-Instrumental_Variables.html) | The Wald estimator and 2SLS: college proximity and the return to schooling ([`causaldata::close_college`](https://rdrr.io/pkg/causaldata/man/close_college.html), Card 1995; fixest IV) | Weak instruments: stormy weather and fish prices at the Fulton market, first-stage F and weak-IV-robust inference (`Fulton.dta`, 16 KB, repo) | done |
| 8 | `panel-data` | Causal Panel Designs | [Ch 8](https://mixtape.scunning.com/08-Panel_Data.html) | Pooled OLS against fixed effects: sex workers’ hourly prices and unprotected sex ([`causaldata::adult_services`](https://rdrr.io/pkg/causaldata/man/adult_services.html), 8 regressors) | The within transformation by hand: demeaning reproduces the fixed-effects estimate, and what time-invariant confounders it removes (same data) | done |
| 9 | `difference-in-differences` | Difference-in-Differences Fundamentals | [Ch 9](https://mixtape.scunning.com/09-Difference_in_Differences.html) | Four averages and three subtractions: the 2x2 estimate equals the interaction regression (simulation, seed 20200403, from the chapter) | Castle doctrine laws and homicide: two-way fixed effects, an event study, and a falsification outcome ([`causaldata::castle`](https://rdrr.io/pkg/causaldata/man/castle.html)) | done |
| 10 | `complex-diff-in-diff` | Complex Diff-in-Diff Designs | [Ch 10](https://mixtape.scunning.com/10-Complex_Diff_in_Diff.html) | Triple differences: a simulated event study where parallel trends fail for the double difference (simulation, seed 20200403, from the chapter) | Staggered adoption: TWFE against Callaway and Sant’Anna on simulated staggered data built from the chapter’s equations, with the Bacon decomposition (did, bacondecomp) | done |
| 11 | `synthetic-control` | Synthetic Control | [Ch 11](https://mixtape.scunning.com/11-Synthetic_Control.html) | Texas prison expansion and Black male incarceration: donor weights and the synthetic Texas ([`causaldata::texas`](https://rdrr.io/pkg/causaldata/man/texas.html); Synth) | Placebo inference: in-space placebos and the ratio of post- to pre-treatment fit, coded by hand (same data) | done |

## Notes

- **No data, no code.** Chapters 1 and 2 only (see above). Every planned
  chapter has a dataset and R code.
- **Data shipped.** Chapters 6 and 7 ship files from outside causaldata:
  `hansen_dwi.csv.gz` (six columns of `hansen_dwi.dta`, 9.5 MB as .dta,
  0.76 MB as gzip CSV) and `fulton.csv` (all of `Fulton.dta`). Chapter 8
  ships nothing: it uses
  [`causaldata::adult_services`](https://rdrr.io/pkg/causaldata/man/adult_services.html)
  in place of `sasp_panel.dta`. The chapter’s other IV example,
  `judge_fe.dta` (58 MB), and Chapter 10’s `brazil.dta` (40 MB) are too
  big to ship and are not used. Chapter 10’s `baker.dta` (5.3 MB) is
  itself simulated, so we simulate our own instead.
- **Heavy chapters.** Chapters 5 (44,000 words) and 10 (50,000 words)
  cover far more than two topics; the plan picks the core of each and
  leaves the rest (bias-corrected matching, coarsened exact matching;
  doubly robust DiD, Sun and Abraham, de Chaisemartin and
  D’Haultfoeuille, imputation, HonestDiD) to drops. Splitting either
  into two tutorials is possible and would shift later orderings, so
  decide before Chapter 5 is written.
- **Packages added to Suggests:** MatchIt (5), rdrobust and rddensity
  (6), did and bacondecomp (10), Synth (11). binsreg and haven turned
  out not to be needed. augsynth, which Chapter 11 also uses, is not on
  CRAN, so it stays out.
- **Render time.** Synth’s optimizer and did’s bootstrap can take tens
  of seconds; cut iterations if needed and say so in a drop.
