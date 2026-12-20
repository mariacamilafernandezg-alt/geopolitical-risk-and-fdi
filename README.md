# Geopolitical shocks and U.S. outward FDI
Maria Camila Fernández Giraldo • 21 emerging economies • 2004–2024

Did higher geopolitical risk coincide with lower U.S. investment? The strongest association appeared in six extreme country-years. It weakened under a broader definition of a shock. These are conditional associations, not causal effects.

## Run the analysis
From this directory run `Rscript analysis.R` with base R. The included panel is sufficient. The script fits six two-way fixed-effects regressions, clusters standard errors by country and writes results.csv. This is a new AI-assisted reconstruction tested with R via webR. It is separate from the original fixest code, which was unavailable.

## Comparison with the final essay
Coefficients are in millions of USD per unit of the indicated variable. The shock indicators compare flagged with unflagged years conditional on continuous volatility, controls and fixed effects. The baseline has country and year effects only in addition to mean GPR.

| Specification | N | Essay coefficient (p) | Reconstruction (p) |
|---|---:|---:|---:|
| Mean risk, baseline |436|−675.499 (.073)|−675.499 (.073)|
| Mean risk with controls |434|−597.257 (.125)|−594.631 (.129)|
| Continuous volatility |434|−1344.614 (.104)|−1338.639 (.108)|
| Extreme shock |434|−1612.9 (.031)|−1612.1 (.030)|
| Extreme shock excluding Russia |413|−1096.7 (.049)|−1101.3 (.049)|
| Broader shock |434|−537.5 (.351)|−530.0 (.359)|

Thresholds are fixed at the essay's Table 4.4 cutoffs of 0.5158 and 0.3667. Six observations exceed the first threshold and nine exceed the second. The six are Russia and Ukraine in 2014 and 2022, Poland in 2022 and Egypt in 2023. Few shocks and only 21 clusters limit inference. Reported figures come from Tables 4.2 and 4.7 and the discussion of Table 4.5.

## Data audit
- country and year identify 441 unique rows. Five FDI and two inflation entries are missing. No missing values were imputed.
- fdi is U.S. outward FDI in USD millions from FDI_DATA.xlsx (BEA per essay). ALL DATA FDI USA .xlsx has identical values. PHIL was standardized to PHL.
- gpr is annual average country risk in GPR_CLEAN.xlsx. vol is the within-year sample standard deviation from [monthly GPR](https://www.matteoiacoviello.com/gpr_files/data_gpr_export.xls). Monthly averages match the supplied panel. Korea is outside the study.
- trade_open is trade as a percentage of GDP from trade_open.xlsx.
- logGDP is the natural log of current USD GDP in millions. inflation is end-of-period CPI change in percent. GDP per country.xls and Inflation Rate.xls are IMF-labelled workbooks. The essay cites World Bank data. These inputs differ slightly from Table 4.1, including maximum log GDP (16.757 vs 16.747). Both legacy files required xlrd's corruption-tolerant reader. Check source vintages before asserting exact replication.
- polyarchy uses [V-Dem via Our World in Data](https://ourworldindata.org/grapher/electoral-democracy-index.csv). The precise vintage used in the original model could not be confirmed.

Optional preprocessing: build.py documents the original workbook layout and requires Python, pandas, NumPy, xlrd and openpyxl. Run it separately beside those five workbooks and the linked downloads saved as monthly.xls and democracy.csv. It assumes the supplied GDP and inflation row order. The R script uses the bundled snapshot and requires no downloads.
