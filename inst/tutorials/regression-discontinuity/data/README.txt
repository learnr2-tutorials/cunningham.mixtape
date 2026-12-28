hansen_dwi.csv.gz

What: 214,558 breath tests from drunk-driving stops in Washington State,
1999 to 2007, one row per stop, from Hansen (2015). Columns:
  bac1        blood alcohol content from the first breath test, recorded
              to 0.001 (0.08 and above is a DUI)
  recidivism  1 if the same driver was stopped again later and blew 0.08
              or higher
  male        1 if the driver is male
  white       1 if the driver is white
  aged        driver's age in years
  acc         1 if the driver was involved in an accident

Source: hansen_dwi.dta from Scott Cunningham's causal-inference-class
repository, https://github.com/scunning1975/causal-inference-class
(file added in commit 1b1a341, 2020-06-11), the file Chapter 6 of Causal
Inference: The Remix reads. That repository is under the MIT License,
Copyright (c) 2020 Scott Cunningham. The data come from Benjamin Hansen,
"Punishment and Deterrence: Evidence from Drunk Driving," American Economic
Review 105 (4): 1581-1617, 2015.

Subset: the original study has 512,694 stops. Hansen gave Cunningham a
subset of 214,558, and this file keeps every one of them.

Changes: kept 6 of the 12 columns (dropped Date, Alcohol1, Alcohol2,
low_score, year, and bac2), rounded bac1 to 0.001, its recorded precision
(the .dta stores it as an inexact float), and saved as gzip-compressed CSV
(about 0.76 MB, against 9.5 MB for the .dta). Made with:

  library(tidyverse)
  haven::read_dta("hansen_dwi.dta") |>
    transmute(bac1 = round(bac1, 3), recidivism, male, white, aged, acc) |>
    haven::zap_formats() |>
    write_csv(gzfile("hansen_dwi.csv.gz"))
