# Prepare the agricultural energy-saving technologies dataset
#
# Source workbook:
#   EU-wide database on energy-saving technologies in agriculture
#   Petropoulou, A. S., & Konstantinos Nychas (2026), Zenodo
#   https://doi.org/10.5281/zenodo.25290619
#
# This script extracts the harmonized database, removes three blank rows
# without a Technology ID, standardizes column names, and writes a CSV.
#
# Required package: readxl
# install.packages("readxl") # run once if needed

library(readxl)

input_file <- "data/agriculture-energy/EU-wide_database_energy_saving_technologies_original.xlsx"
output_file <- "data/agriculture-energy/agricultural_energy_saving_technologies.csv"

# Read the harmonized sheet from the original workbook.
technology_data <- read_excel(
  input_file,
  sheet = "Harmonized Database"
)

# Keep rows that represent an identified technology.
technology_data <- technology_data[
  !is.na(technology_data$`Technology ID`),
]

# Standardize column names to lowercase snake_case.
clean_names <- function(x) {
  x <- trimws(x)
  x <- gsub("([a-z0-9])([A-Z])", "\\1_\\2", x)
  x <- tolower(x)
  x <- gsub("[^a-z0-9]+", "_", x)
  x <- gsub("^_|_$", "", x)
  x
}

names(technology_data) <- clean_names(names(technology_data))

# Basic checks.
stopifnot(nrow(technology_data) == 137)
stopifnot(!anyDuplicated(technology_data$technology_id))

# Export the curated data.
write.csv(
  technology_data,
  output_file,
  row.names = FALSE,
  na = ""
)

# Review the result.
dim(technology_data)
head(technology_data)
