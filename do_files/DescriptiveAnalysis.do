clear all
set more off

global project "/Users/brendanmeckler/Desktop/Advanced Methods F26/Project-Replication-Meckler"
cd "$project"

use "final_dataset.dta", clear

* ==========================================
* 1. SAMPLE OVERVIEW
* ==========================================

count
describe
summarize
misstable summarize

* 2. DESCRIPTIVE STATISTICS
* ==========================================

* Main dependent variables
tab prioritize_environ, missing
tab consequence_percept, missing

* Main independent variables
tab overall_evange, missing
tab devotion_model, missing
tab individualism, missing

* Control variables
tab sex, missing
tab econstatus, missing
tab classid, missing
tab race, missing
tab educ_attain, missing
summarize age, detail

* Religious affiliation
tab religion, missing

* Country distribution
tab country, missing

* ==========================================
* 3. COUNTRY COMPARISONS via cross tabs and visualizations
* ==========================================

tab country prioritize_environ, row
tab country consequence_percept, row
tab country overall_evange, row

* Mean outcome proportions by country
graph bar (mean) prioritize_environ, ///
    over(country, label(angle(45) labsize(small))) ///
    ytitle("Proportion prioritizing environment") ///
    title("Environmental Prioritization Across Countries") ///
    ylabel(0(.2)1) ///
    graphregion(color(white))

graph export "Descriptive_Environmental_By_Country.png", ///
    width(2400) replace

graph bar (mean) consequence_percept, ///
    over(country, label(angle(45) labsize(small))) ///
    ytitle("Proportion perceiving health consequences") ///
    title("Climate-Health Perceptions Across Countries") ///
    ylabel(0(.2)1) ///
    graphregion(color(white))

graph export "Descriptive_Health_Perceptions_By_Country.png", ///
    width(2400) replace

graph bar (mean) overall_evange, ///
    over(country, label(angle(45) labsize(small))) ///
    ytitle("Proportion identifying as Evangelical") ///
    title("Evangelical Identification Across Countries") ///
    ylabel(0(.2)1) ///
    graphregion(color(white))

graph export "Descriptive_Evangelical_By_Country.png", ///
    width(2400) replace
	
	
* ==========================================
* BIVARIATE ANALYSIS
* ==========================================

* Evangelical identification and environmental prioritization
tab overall_evange prioritize_environ, row chi2

* Evangelical identification and climate-health perceptions
tab overall_evange consequence_percept, row chi2

* Religious devotion and environmental prioritization
tab devotion_model prioritize_environ, row chi2

* Religious devotion and climate-health perceptions
tab devotion_model consequence_percept, row chi2



* Individualism and environmental prioritization
tab prioritize_environ individualism, row chi2

* Individualism and climate-health perceptions
tab consequence_percept individualism, row chi2

* Country and environmental prioritization
tab country prioritize_environ, row chi2

* Country and climate-health perceptions
tab country consequence_percept, row chi2

* Priotize enviro and perceive consequences
tab prioritize_environ consequence_percept, row chi2

tab devotion_model, missing
summarize devotion_model

