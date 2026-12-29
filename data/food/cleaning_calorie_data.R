
# ------------------------------------------------------------
# Prepare Daily Calorie Supply Comparison: 1974 vs. 2024
#
# Source: Our World in Data
# Dataset: Daily supply of calories per person
# https://ourworldindata.org/grapher/daily-per-capita-caloric-supply
#
# Purpose:
# Create a country-level dataset comparing daily calorie
# supply per person in 1974 and 2024.
#
# Output:
# calorie_supply_1974_2024.csv
# ------------------------------------------------------------


# 1. Read the original dataset --------------------------------
calorie_data <- read.csv(
  "data/food/daily-per-capita-caloric-supply.csv",
  check.names = FALSE
)

# 2. Select the relevant variables ----------------------------

calorie_data <- calorie_data[, c(
  "Entity",
  "Code",
  "Year",
  "Daily calorie supply per person"
)]


# 3. Check the original data ----------------------------------

# Check for missing values
colSums(is.na(calorie_data))

# Check for duplicate country-year observations
sum(duplicated(calorie_data[c("Entity", "Year")]))

# Examine the years included
range(calorie_data$Year)


# 4. Extract observations from 1974 and 2024 ------------------

calories_1974 <- subset(calorie_data, Year == 1974)

calories_2024 <- subset(calorie_data, Year == 2024)


# 5. Rename variables -----------------------------------------

names(calories_1974)[names(calories_1974) ==
                       "Daily calorie supply per person"] <- "calories_1974"

names(calories_2024)[names(calories_2024) ==
                       "Daily calorie supply per person"] <- "calories_2024"


# 6. Match countries with observations in both years ----------

# Merge using country name and country code.
# Only entities with observations in BOTH years are retained.

calorie_comparison <- merge(
  calories_1974[, c("Entity", "Code", "calories_1974")],
  calories_2024[, c("Entity", "Code", "calories_2024")],
  by = c("Entity", "Code"),
  all = FALSE
)


# 7. Calculate the change in daily calorie supply -------------

calorie_comparison$change <-
  calorie_comparison$calories_2024 -
  calorie_comparison$calories_1974


# 8. Rename and organize variables ----------------------------

names(calorie_comparison)[names(calorie_comparison) == "Entity"] <-
  "country"

names(calorie_comparison)[names(calorie_comparison) == "Code"] <-
  "code"

calorie_comparison <- calorie_comparison[
  , c("country", "code", "calories_1974",
      "calories_2024", "change")
]

# Sort alphabetically by country
calorie_comparison <- calorie_comparison[
  order(calorie_comparison$country),
]


# 9. Check the final dataset ----------------------------------

# Number of countries and territories
nrow(calorie_comparison)

# Check for missing values
colSums(is.na(calorie_comparison))

# View the first few observations
head(calorie_comparison)

# Summary statistics
summary(calorie_comparison)


# 10. Export the prepared dataset -----------------------------

write.csv(
  calorie_comparison,
  "data/food/calorie_supply_1974_2024.csv",
  row.names = FALSE
)
# ------------------------------------------------------------
# End of script
# ------------------------------------------------------------
