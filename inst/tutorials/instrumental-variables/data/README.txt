fulton.csv
----------

Daily prices and quantities of whiting at the Fulton Fish Market, New York,
on 111 market days from December 2, 1991, to May 8, 1992, collected by
Kathryn Graddy.

  Graddy, Kathryn. 2006. "The Fulton Fish Market." Journal of Economic
  Perspectives 20 (2): 207-20.

Source file: Fulton.dta from the data repository of Scott Cunningham's
Causal Inference: The Mixtape,
https://github.com/scunning1975/mixtape/raw/master/Fulton.dta
(16,423 bytes, MD5 dfcab9db1c2c7071638d7d2f8157a46c), downloaded on
2026-12-27. The repository is under an MIT-style license, "Copyright (c)
[2020] [Anthony Scott Cunningham]".

The file was read with haven::read_dta() and written with write.csv()
(row.names = FALSE, quote = FALSE). Every row and column is kept, with the
original column names and values unchanged:

  Mon, Tue, Wed, Thu  1 on that day of the week (Friday is the base)
  Date                the date as a number, yymmdd (911202 = 1991-12-02)
  Stormy              1 if the weather at sea in the preceding days was stormy
  Mixed               1 if the weather at sea in the preceding days was mixed
  p                   log of the average price per pound
  q                   log of the quantity sold, in pounds
  Rainy, Cold         1 if the day was rainy or cold on shore
  Wind, Wind2         a measure of wind speed at sea, and its square

The book's chapter describes Stormy, p, and q. The descriptions of Mixed,
Rainy, Cold, Wind, and Wind2 follow Graddy (2006) and Angrist, Graddy, and
Imbens (2000) and are given for orientation only; the tutorial uses Stormy
and Mixed.
