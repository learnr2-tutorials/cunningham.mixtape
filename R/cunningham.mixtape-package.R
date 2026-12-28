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
