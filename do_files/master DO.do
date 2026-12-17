****************************************************
* REPLICATION PROJECT
* MASTER DO-FILE
****************************************************

clear all
set more off
set linesize 100

* Set project directories, so that way any one can run the files without using my laptop/pathways
global project "/Users/brendanmeckler/Desktop/Advanced Methods F26/Project-Replication-Meckler"
global data "$project/data"
global dofiles "$project/do_files"
global output "$project/output"

* Make sure the output folder exists for any figures and tables created
capture mkdir "$output"

* Start log (begins replication protocol)
capture log close
log using "$output/replication_log.smcl", replace 

* 1. Run the do file that Creates and Cleans the raw dataset
do "$dofiles/Creating and Cleaning Data.do"

* 2. Run the do file that completes the descriptive analyses + descriptive vizualizations
do "$dofiles/DescriptiveAnalysis.do"

* 3. Run the do file that completes the Multivariate regression and advanced vizualizations
do "$dofiles/MultivariateRegression.do"

* Close log
log close

display "REPLICATION COMPLETED SUCCESSFULLY"





