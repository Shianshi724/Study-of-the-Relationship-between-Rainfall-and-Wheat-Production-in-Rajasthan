* REGRESSION OF PRODUCTION ON RAINFALL (pct_departure)
* District-wise output

clear all
set more off

* 1. LOAD PRODUCTION DATA
import excel "C:/Project1/production data.xlsx", sheet("Sheet1") firstrow clear

rename Production production
rename District district
rename Year year_raw

* Convert Year like "1997 - 1998" → 1998
gen year = real(substr(year_raw, 8, 4))
drop year_raw

save "C:\Project1\prod_clean.dta", replace

* 2. LOAD RAINFALL DATA
import delimited "C:\Project\4 to find rain deficit or excess\districts_with_dummies.csv", clear

rename year year

keep district year pct_departure

save "C:\Project1\rain_clean.dta", replace

* 3. MERGE DATA
use "C:\Project1\prod_clean.dta", clear
merge 1:1 district year using "C:\Project1\rain_clean.dta"

keep if _merge == 3
drop _merge

* DISTRICT-WISE REGRESSION - ALL DISTRICTS CSV
levelsof district, local(dlist)

* Creating a dataset to store results
tempfile results
save `results', emptyok

foreach d of local dlist {

    preserve
    keep if district == "`d'"

    regress production pct_departure

    scalar pval = 2 * ttail(e(df_r), abs(_b[pct_departure]/_se[pct_departure]))
    local sigmsg = "Not statistically significant"
    if (pval < 0.05) local sigmsg = "Statistically significant at 5% level"
	if (pval < 0.01) local sigmsg = "Statistically significant at 1% level"
    * Add results to the dataset
    clear
    set obs 1
    gen district = "`d'"
    gen coef = _b[pct_departure]
    gen se = _se[pct_departure]
    gen t_stat = _b[pct_departure]/_se[pct_departure]
    gen p_value = pval
    gen significance = "`sigmsg'"

    append using `results'
    save `results', replace

    restore
}

* Export all results to all_districts_regression
use `results', clear
export delimited "C:\Project1\all_districts_regression.csv", replace
