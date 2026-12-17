*Project Title: 

**Author: Brendan Meckler, U-Iowa, brendan-meckler@uiowa.edu
**Date:** [2026-12-17]
**Stata Version 19.5**

---

*1. Overview

*This project seeks to identify the relationship between religious identity, policy agenda preferences, and perceptions of personal consequences of climate change. The RQ: how does religious identity in Latin America shape perceived consequences of climate change and agenda prioritization? The code in this zip file provides the 2024 Latinobarometro raw data, subsets the data to include only relevant variables, cleans the data to account for missingness and complexities in how the survey categorizes different religious labels, and then completes a series of univariate, bivariate, and logistic analysis and visualizes the results.

---

*2. Folder Structure
*
*	READ ME + Lab Book
*		Contains this file + description of all coding decisions utilized, edits, diagnostics, etc	
*
*	Data Folder
*		Original, unmodified source data files + Codebook
*		LB24_REAL.xlsx
*		final_dataset.dta

*	Folder called do_files
*		master DO
*		Creating and Cleaning Data
*		DescriptiveAnalysis.do
*		MultivariateRegression.do

*	Folder called "output" 
*		Contains the replication log AND all .png files or .rtf files


* 3. Data Sources and Availability
*	The only data set used is the 2024 Latinobarometro, a publically available dataset offered in a wide variety of file 	
*	formats at the  following URL: https://www.latinobarometro.org/latinobarometro-2024

* 	I downloaded the Excel version of the data and import it to Stata. The Codebook for the 2024 version is unavailable, so t
*	the 2023 Codebook is used instead

* 4. Computational Requirements & Packages

* **Software:** Stata [Version 19.5]
* **Required Packages **
  * `estout` (for exporting regression tables)
  



