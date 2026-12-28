#' Tutorials for Causal Inference: The Mixtape
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *Causal Inference: The Mixtape* by Scott Cunningham, following the second
#' edition that the author is writing online as *Causal Inference: The Remix*.
#' Tutorials are built with the learnr2 package: Quarto documents rendered to
#' static web pages. Students do the work in their own `analysis.qmd`, using
#' AI, and submit evidence of each step.
#'
#' @description
#' The cunningham.mixtape package provides interactive tutorials on causal inference: potential outcomes and randomization, directed acyclic graphs, matching and unconfoundedness, regression discontinuity, instrumental variables, panel data, difference-in-differences, and synthetic control.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Potential Outcomes and Randomization} (potential-outcomes): Chapter 3 --- potential and realized outcomes, the switching equation, the ATE, ATT and ATU, the decomposition of the simple difference in means, selection bias, randomization, and randomization inference, with a simulated hospital and the Thornton HIV experiment
#'   \item \strong{Directed Acyclic Graphs} (directed-acyclic-graphs): Chapter 4 --- causal diagrams with dagitty and ggdag, backdoor paths, the backdoor criterion, colliders and collider bias, with simulations of schooling and earnings, movie stars, and discrimination
#'   \item \strong{Unconfoundedness} (unconfoundedness): Chapter 5 --- confounders, unconfoundedness and common support, subclassification with ATE and ATT weights, propensity scores, inverse probability weighting, and matching, with the Titanic and a job-training experiment
#'   \item \strong{Regression Discontinuity} (regression-discontinuity): Chapter 6 --- running variables and cutoffs, the sharp design, density and covariate balance tests, local linear regression, bandwidths, and robust inference, with drunk-driving stops in Washington State
#'   \item \strong{Instrumental Variables} (instrumental-variables): Chapter 7 --- the Wald estimator, two stage least squares, compliers and the LATE, weak instruments, and Anderson-Rubin inference, with college proximity and earnings and the price of fish at the Fulton market
#'   \item \strong{Causal Panel Designs} (panel-data): Chapter 8 --- panel data, pooled OLS, fixed effects, the within transformation, and clustered standard errors, with a panel survey of sex workers' sessions with clients
#'   \item \strong{Difference-in-Differences Fundamentals} (difference-in-differences): Chapter 9 --- four averages and three subtractions, parallel trends, no anticipation, event studies, and falsification tests, with a simulated panel of firms and state castle doctrine laws
#'   \item \strong{Complex Diff-in-Diff Designs} (complex-diff-in-diff): Chapter 10 --- triple differences, staggered adoption, the Bacon decomposition, and the Callaway and Sant'Anna estimator, with simulated earnings and a simulated panel of firms
#'   \item \strong{Synthetic Control} (synthetic-control): Chapter 11 --- donor weights, the importance matrix, a synthetic Texas, and in-space placebo inference, with the expansion of Texas prisons in 1993
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "cunningham.mixtape")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
