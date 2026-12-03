# walkathon

Step counts from the Walktober Challenge.

## Datasets

| Dataset | Description | Columns |
|---|---|---|
| `walktober` | Daily step counts, October 2025 and 2026 | team, name, year, date, steps |
| `participants` | Staff or student position, from the year a person started or changed | name, position, year |

## Installation

From the package root:

```r
# install.packages("devtools")
devtools::install()
```

<!--## Usage

```r
library(walkathon)

head(walktober)

# Add position to the step counts.
# participants has no yearly repeats, so take each person's latest
# position as at the year of the steps
d <- merge(walktober, participants, by = "name", suffixes = c("", "_from"))
d <- d[d$year_from <= d$year, ]
d <- d[order(d$name, d$date, -d$year_from), ]
d <- d[!duplicated(d[c("name", "date")]), ]
```
-->
<!--
## Updating the step data

Put the step files in `data-raw/`, named like `steps_Oct_2025.csv`, then run from the package root:

```r
devtools::load_all()
walktober <- combine_steps()
save(walktober, file = "data/walktober.rda", compress = "bzip2", version = 3)
```
-->
## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
