# Getting and Cleaning Data Course Project

This repository contains the R script, code book, and documentation for the Johns Hopkins University *Getting and Cleaning Data* course project.

## Repository Files
- `run_analysis.R`: R script that downloads, merges, cleans, and summarizes the UCI HAR Dataset into a tidy dataset.
- `CodeBook.md`: Describes the raw data source, all cleaning transformations, and every variable in the output dataset.
- `tidy_data.txt`: The final tidy dataset containing the average of each mean and standard deviation variable for each activity and each subject (180 rows, 68 columns).
- `README.md`: Overview of the repository and instructions for reproducing the analysis.

## How to Run the Analysis
1. Ensure R and the `dplyr` package are installed (`install.packages("dplyr")`).
2. Clone or download this repository and set your R working directory to the repository folder.
3. Run the script in R or RStudio:
   ```r
   source("run_analysis.R")
