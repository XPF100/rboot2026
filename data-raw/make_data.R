# Builds data/nhanes_adults.csv, the main workshop dataset.
#
# Source: the NHANES R package, which repackages CDC's National Health and
# Nutrition Examination Survey (2009-2010 and 2011-2012 cycles). NHANES data are
# public domain. This subset keeps adults (18+) and one row per participant.
#
# NOTE: The NHANES package data are a resampled teaching version WITHOUT the
# survey design weights, so estimates are NOT nationally representative.
# That is fine for learning R; real NHANES analyses should use the survey package.
#
# Quarto runs this automatically before rendering the site (see _quarto.yml).

out_file <- file.path("data", "nhanes_adults.csv")

if (!file.exists(out_file)) {
  suppressPackageStartupMessages({
    library(NHANES)
    library(dplyr)
    library(readr)
  })

  dir.create("data", showWarnings = FALSE)

  nhanes_adults <- NHANES::NHANES |>
    filter(Age >= 18) |>
    distinct(ID, .keep_all = TRUE) |>
    transmute(
      id            = ID,
      survey_cycle  = as.character(SurveyYr),
      sex           = as.character(Gender),
      age           = Age,
      race_eth      = as.character(Race1),
      education     = as.character(Education),
      marital       = as.character(MaritalStatus),
      hh_income     = trimws(as.character(HHIncome)),
      poverty_ratio = Poverty,
      weight_kg     = Weight,
      height_cm     = Height,
      bmi           = round(BMI, 1),
      bp_sys        = BPSysAve,
      bp_dia        = BPDiaAve,
      tot_chol      = TotChol,
      diabetes      = as.character(Diabetes),
      health_gen    = recode(as.character(HealthGen), "Vgood" = "Very good"),
      depressed     = as.character(Depressed),
      sleep_hrs     = SleepHrsNight,
      phys_active   = as.character(PhysActive),
      smoke100      = as.character(Smoke100),
      smoke_now     = as.character(SmokeNow)
    )

  write_csv(nhanes_adults, out_file, na = "")
  message("Wrote ", out_file, " (", nrow(nhanes_adults), " rows)")
}
