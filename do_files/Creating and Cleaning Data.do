****************************************************
* CREATING AND CLEANING DATA
****************************************************

* Set project directories
global project "/Users/brendanmeckler/Desktop/Advanced Methods F26/Project-Replication-Meckler"
global data "$project/data"
global output "$project/output"

cd "$project"

* Confirm Excel file exists
confirm file "$data/LB24_REAL.xlsx"

* Import data
import excel "$data/LB24_REAL.xlsx", firstrow clear

*these lines rename variables into something more intuitive
rename P6NCV4 consequence_percept // binary variable
rename P35ST eco_vs_enviro // binary variable
rename S1Religión religion //categorical variable
rename S1APrácticare~a devotion // ordinal variable 0-4
rename P57NHacerlasc~o individualism // ordinal variable 0-10
rename SEXO sex // binary variable
rename S2Clasesocial~a classid // ordinal variable, class id is self identified
rename S3Cuánseguido~i  econstatus // based on frequency of going without food
rename S7RazaEtniaal~c race // categorical variable
rename S11Niveldeest~o educ_attain // years of education received
rename EDADEdad age // raw age
rename IDENPAPaís country // categorical



* Label country codes so graphs and tables display country names
label define country_lbl ///
    32  "Argentina" ///
    68  "Bolivia" ///
    76  "Brasil" ///
    152 "Chile" ///
    170 "Colombia" ///
    188 "Costa Rica" ///
    214 "Rep. Dominicana" ///
    218 "Ecuador" ///
    222 "El Salvador" ///
    320 "Guatemala" ///
    340 "Honduras" ///
    484 "México" ///
    591 "Panamá" ///
    600 "Paraguay" ///
    604 "Perú" ///
    858 "Uruguay" ///
    862 "Venezuela", replace

label values country country_lbl


* Verify country labels to make sure it worked
tab country,nolabel

*------------------------------------------------------------
* Preserve original religious devotion variable, need to make a second version later so
*------------------------------------------------------------

clonevar devotion_model = devotion

*------------------------------------------------------------
* DATA CLEANING (for missing data or other responses given outside of the categories of interest)
*------------------------------------------------------------

replace eco_vs_enviro = . if eco_vs_enviro < 0
replace religion = . if religion < 0
replace individualism = . if individualism < 0
replace classid = . if classid < 0
replace econstatus = . if econstatus < 0
replace race = . if race < 0

*------------------------------------------------------------
* Clean religious devotion analysis variable
*------------------------------------------------------------

* Convert structural inapplicability and other negative codes to missing
replace devotion_model = . if devotion_model < 0

* Apply value labels
label define devotion_lbl ///
    1 "Very devout" ///
    2 "Devout" ///
    3 "Not very devout" ///
    4 "Not devout at all", replace

label values devotion_model devotion_lbl
label variable devotion_model "Religious devotion"

* Verify
tab devotion, missing
tab devotion_model, missing



* Retain valid values:
* Religion: 1-14, 96 = Other, 97 = None
* Individualism: 0-10
* Age: retain all observed ages, including 97 and 98
* Education: retain original 1-17 coding
* Consequence perception: retain 0 and 1
* Sex and country: retain original codes

* Review cleaned variables
summarize
misstable summarize

tab eco_vs_enviro, missing
tab consequence_percept, missing
tab religion, missing
tab devotion_model, missing
tab individualism, missing
tab econstatus, missing
tab age, missing
tab educ_attain, missing


* ==========================================
* CREATE ANALYSIS VARIABLES
* ==========================================

* Environmental prioritization
gen prioritize_environ = (eco_vs_enviro == 1) ///
    if !missing(eco_vs_enviro)

* Evangelical identification
gen overall_evange = inlist(religion, 2, 3, 4, 5) ///
    if !missing(religion)

* Evangelical identification combined with devotion
gen devout_evange = ///
    (overall_evange == 1 & inlist(devotion_model, 1, 2)) ///
    if !missing(overall_evange, devotion_model)

label define binary_lbl 0 "No" 1 "Yes", replace
label values prioritize_environ binary_lbl
label values overall_evange binary_lbl
label values devout_evange binary_lbl

* Review derived variables
tab prioritize_environ, missing
tab overall_evange, missing
tab devout_evange, missing

* Check the relationship between original and derived variables
tab religion overall_evange, missing
tab eco_vs_enviro prioritize_environ, missing


* ==========================================
* STEP 4: SAVE FINAL DATASET
* ==========================================

order country age sex religion devotion devotion_model ///
    overall_evange devout_evange ///
    eco_vs_enviro prioritize_environ ///
    consequence_percept individualism ///
    classid econstatus race educ_attain

save "final_dataset.dta", replace


describe
count
summarize
