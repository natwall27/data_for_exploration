# Import 1,000 cases/rows.
url <- "https://data.austintexas.gov/resource/pyqf-r2dc.csv?$limit=1000"

# Save data frame as object.
animal_intakes <- read.csv(url)

# Import package to reformat dates.
library(lubridate)

# Reformat dates for ease of use.
animal_intakes$source_date <- as.Date(animal_intakes$source_date)
animal_intakes$date_of_birth <- as.Date(animal_intakes$date_of_birth)

# Create new variable to estimate age of animal in years 
# using date_of_birth and source_date.
animal_intakes$age_years <- as.numeric(
  animal_intakes$source_date - animal_intakes$date_of_birth
) / 365.2425

# Replace source_date name to intake_date for clearer interpretation.
names(animal_intakes)[names(animal_intakes) == "source_date"] <- "intake_date"

# Select and rename the variables
animal_intakes_clean <- animal_intakes[, c(
  "animal_id",
  "type",
  "source_name",
  "ispreviouslyspayedneutered",
  "intake_date",
  "date_of_birth",
  "age_years"
)]

names(animal_intakes_clean)[
  names(animal_intakes_clean) == "ispreviouslyspayedneutered"
] <- "previously_spayed_neutered"

# Save the cleaned dataset
write.csv(
  animal_intakes_clean,
  "data/animals/animal_shelter_intakes.csv",
  row.names = FALSE,
  na = ""
)
