
* ============================================================
* Logistic regression models
* ============================================================

clear all
set more off

global project "/Users/brendanmeckler/Desktop/Advanced Methods F26/Project-Replication-Meckler"
cd "$project"

* Load cleaned dataset
use "final_dataset.dta", clear

* Install table package if needed
ssc install estout, replace

* Start estimates collection
eststo clear


* ============================================================
* MODEL A1: ENVIRONMENTAL PRIORITIZATION, 
*indexed appropriate variables to the individual instead of group, set Brazil as the base line category, and add robust standard errors
* Full analytical sample (including non religious identifiers)
* ============================================================

eststo A1: logit prioritize_environ ///
    overall_evange ///
    individualism ///
    i.sex ///
    age ///
    i.econstatus ///
    i.race ///
    i.educ_attain ///
    ib76.country, ///
    vce(robust)

* ============================================================
* MODEL A2: CLIMATE-HEALTH PERCEPTIONS
* Full analytical sample
**indexed appropriate variables to the individual instead of group, set Brazil as the base line category, and add robust standard errors
* Full analytical sample (including non religious identifiers)
* ============================================================

eststo A2: logit consequence_percept ///
    overall_evange ///
    individualism ///
    i.sex ///
    age ///
    i.econstatus ///
    i.race ///
    i.educ_attain ///
    ib76.country, ///
    vce(robust)

* ============================================================
* MODEL B1: ENVIRONMENTAL PRIORITIZATION
* Religious-practice subsample (non religious excluded)
**indexed appropriate variables to the individual instead of group, set Brazil and "very devout" as the base line category, and add robust standard errors,


* ============================================================

eststo B1: logit prioritize_environ ///
    overall_evange ///
    iib1.devotion_model ///
    individualism ///
    i.sex ///
    age ///
    i.econstatus ///
    i.race ///
    i.educ_attain ///
    ib76.country ///
    if !missing(devotion_model), ///
    vce(robust)

* ============================================================
* MODEL B2: CLIMATE-HEALTH PERCEPTIONS
 *Religious-practice subsample (non religious excluded)
**indexed appropriate variables to the individual instead of group, set Brazil and "very devout" as the base line category, and add robust standard errors
* ============================================================

eststo B2: logit consequence_percept ///
    overall_evange ///
    ib1.devotion_model ///
    individualism ///
    i.sex ///
    age ///
    i.econstatus ///
    i.race ///
    i.educ_attain ///
    ib76.country ///
    if !missing(devotion_model), ///
    vce(robust)

* ============================================================
* EXPORT COMBINED REGRESSION TABLE
* ============================================================


* ============================================================
* DISPLAY MODEL RESULTS
* ============================================================

estimates table A1 A2 B1 B2, ///
    b(%9.3f) se(%9.3f) stats(N)

display "Regression analysis completed."


count if !missing(prioritize_environ, overall_evange, ///
    individualism, sex, age, econstatus, race, ///
    educ_attain, country)

count if !missing(consequence_percept, overall_evange, ///
    individualism, sex, age, econstatus, race, ///
    educ_attain, country)

count if !missing(prioritize_environ, overall_evange, ///
    devotion_model, individualism, sex, age, ///
    econstatus, race, educ_attain, country)

count if !missing(consequence_percept, overall_evange, ///
    devotion_model, individualism, sex, age, ///
    econstatus, race, educ_attain, country)
	
	
* ============================================================
* SENSITIVITY CHECK: MATCHED SAMPLES
* Compare models with and without devotion_model
* on identical estimation samples
* ============================================================

* Environmental prioritization: matched sample
eststo A1_matched: logit prioritize_environ ///
    overall_evange ///
    individualism ///
    i.sex ///
    age ///
    i.econstatus ///
    i.race ///
    i.educ_attain ///
    ib76.country ///
    if !missing(devotion_model), ///
    vce(robust)

* Climate-health perceptions: matched sample
eststo A2_matched: logit consequence_percept ///
    overall_evange ///
    individualism ///
    i.sex ///
    age ///
    i.econstatus ///
    i.race ///
    i.educ_attain ///
    ib76.country ///
    if !missing(devotion_model), ///
    vce(robust)
	
* Export matched-sample sensitivity analysis

esttab A1_matched B1 A2_matched B2 ///
    using "Matched_Sample_Comparison.rtf", ///
    replace ///
    mtitles("Environment: Matched A1" ///
            "Environment: Devotion B1" ///
            "Health: Matched A2" ///
            "Health: Devotion B2") ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    stats(N r2_p, fmt(0 3) ///
          labels("Observations" "Pseudo R-squared")) ///
    star(* 0.05 ** 0.01 *** 0.001) ///
    title("Matched-Sample Regression Comparison") ///
    label

	
*Vizualizations

*Coefficient plots to show evangelical coefficients across models
coefplot ///
    (A1, keep(overall_evange) ///
        label("Environmental prioritization — Full")) ///
    (A1_matched, keep(overall_evange) ///
        label("Environmental prioritization — Matched")) ///
    (A2, keep(overall_evange) ///
        label("Climate-health perception — Full")) ///
    (A2_matched, keep(overall_evange) ///
        label("Climate-health perception — Matched")), ///
    xline(0, lpattern(dash) lcolor(gs10) lwidth(medium)) ///
    title("Evangelical Identification Across Model Specifications", ///
        size(medium)) ///
    subtitle("Adjusted logit coefficients with 95% confidence intervals", ///
        size(small)) ///
    xtitle("Logit coefficient (log odds)", size(small)) ///
    ytitle("") ///
    ylabel(, angle(0) labsize(small) noticks) ///
    xlabel(, labsize(small) grid glcolor(gs15) glpattern(solid)) ///
    legend(position(6) rows(2) size(small) ///
        region(lcolor(white) fcolor(white))) ///
    ciopts(recast(rcap) lwidth(medium)) ///
    msymbol(circle) ///
    msize(medium) ///
    plotregion(margin(medium)) ///
    graphregion(color(white)) ///
    name(coef_evangelical, replace)

graph export "Coefficient_Plot_Evangelical.png", ///
    width(2400) replace


*Coeff plot across levels of devotion
coefplot ///
    (B1, keep(2.devotion_model 3.devotion_model 4.devotion_model) ///
        label("Environmental prioritization")) ///
    (B2, keep(2.devotion_model 3.devotion_model 4.devotion_model) ///
        label("Climate-health perceptions")), ///
    xline(0, lpattern(dash) lcolor(gs8)) ///
    title("Religious Devotion Across Outcomes") ///
    subtitle("Reference category: Very devout") ///
    xtitle("Coefficient (log odds)") ///
    ylabel(, angle(0)) ///
    legend(position(6)) ///
    ciopts(recast(rcap)) ///
    msymbol(circle) ///
    name(coef_devotion, replace)

graph export "Coefficient_Plot_Devotion.png", replace



* ==========================================
* FOUR-MODEL PREDICTED PROBABILITY COMPARISON
* ==========================================

** ==========================================
* PANEL 1: ENVIRONMENT — FULL SAMPLE (A1)
* ==========================================

estimates restore A1
margins, at(overall_evange=(0 1)) predict(pr)

marginsplot, ///
    title("A1: Environment — Full Sample") ///
    ytitle("Predicted probability") ///
    xtitle("Evangelical identity") ///
    xlabel(0 "No" 1 "Yes") ///
    ylabel(0 "0" .5 "0.5" 1 "1", labsize(small)) ///
    yscale(range(0 1)) ///
    recast(scatter) recastci(rcap) ///
    name(panel_A1, replace)


* ==========================================
* PANEL 2: ENVIRONMENT — MATCHED SAMPLE
* ==========================================

estimates restore A1_matched
margins, at(overall_evange=(0 1)) predict(pr)

marginsplot, ///
    title("A1: Environment — Matched Sample") ///
    ytitle("") ///
    xtitle("Evangelical identity") ///
    xlabel(0 "No" 1 "Yes") ///
    ylabel(none) ///
    yscale(range(0 1)) ///
    recast(scatter) recastci(rcap) ///
    name(panel_A1_matched, replace)


* ==========================================
* PANEL 3: CLIMATE-HEALTH — FULL SAMPLE
* ==========================================

estimates restore A2
margins, at(overall_evange=(0 1)) predict(pr)

marginsplot, ///
    title("A2: Climate-Health — Full Sample") ///
    ytitle("Predicted probability") ///
    xtitle("Evangelical identity") ///
    xlabel(0 "No" 1 "Yes") ///
    ylabel(0 "0" .5 "0.5" 1 "1", labsize(small)) ///
    yscale(range(0 1)) ///
    recast(scatter) recastci(rcap) ///
    name(panel_A2, replace)


* ==========================================
* PANEL 4: CLIMATE-HEALTH — MATCHED SAMPLE
* ==========================================

estimates restore A2_matched
margins, at(overall_evange=(0 1)) predict(pr)

marginsplot, ///
    title("A2: Climate-Health — Matched Sample") ///
    ytitle("") ///
    xtitle("Evangelical identity") ///
    xlabel(0 "No" 1 "Yes") ///
    ylabel(none) ///
    yscale(range(0 1)) ///
    recast(scatter) recastci(rcap) ///
    name(panel_A2_matched, replace)


* ==========================================
* COMBINE ALL FOUR PANELS
* ==========================================

graph combine ///
    panel_A1 panel_A1_matched ///
    panel_A2 panel_A2_matched, ///
    cols(2) ///
    title("Evangelical Identity and Environmental Attitudes") ///
    subtitle("Adjusted predicted probabilities across model specifications") ///
    note("Points show predicted probabilities; bars show 95% confidence intervals.") ///
    graphregion(color(white)) ///
    name(four_model_comparison, replace)

graph export "Four_Model_Predicted_Probability_Comparison.png", ///
    width(2400) replace
