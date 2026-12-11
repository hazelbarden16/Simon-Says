#Data Cleaning 
install.packages("dplyr")
library(dplyr)

#I added this code to get the data in
TEAM_DATA <- read.csv("Wizards_data.csv")
install.packages("opexlsx")
library(openxlsx)
A <- read.xlsx("A.xlsx")
B <- read.xlsx("B.xlsx")
P <- read.xlsx("P.xlsx")
SouthEast <- read.xlsx("SouthEast.xlsx")

TEAM_DATA <- TEAM_DATA %>%
  mutate(Region = "z")

TEAM_DATA <- TEAM_DATA %>%
  mutate(Smoker = "NA")

TEAM_DATA <- TEAM_DATA %>%
  mutate(SES5 = "NA")

head(TEAM_DATA)
head(A)
head(B)
head(P)

head(SouthEast)

library(dplyr)

TEAM_DATA <- TEAM_DATA %>%
  rename(
    Age = AGE,
    PH = `Physical health`,
    MH = `Mental health status`,
    Gender = G
  ) %>%
  select(-Region) %>%
  mutate(Region = "Z")

SouthEast <- SouthEast %>%
  rename(
    PH = Physical,
    MH = Mental
  )

COMBINED_DATA <- bind_rows(TEAM_DATA, A, B, P, SouthEast)

COMBINED_DATA <- COMBINED_DATA %>%
  mutate(Smoker = case_when(
    toupper(trimws(Smoker)) %in% c("Y", "YES", "CURRENT") ~ "Y",
    toupper(trimws(Smoker)) %in% c("N", "NO") ~ "N",
    TRUE ~ Smoker
  ))

COMBINED_DATA <- COMBINED_DATA %>%
  mutate(PH = case_when(
    toupper(trimws(PH)) %in% c("Y", "YES", "YES SOMETIMES", "YES OFTEN") ~ "Y",
    toupper(trimws(PH)) %in% c("N", "NO") ~ "N",
    TRUE ~ as.character(PH)
  ))

#feedback
#first line caused an error due to missing hashtag
#I added in the code to the team data in
#Error stating that object A is not 
#I needed to add them and import them so you should have not converted them to csv
#Difficult to reproduce - got an error in rename as it said can't rename columns that don't exist - that was due to a spelling mistake in physical
#Apart from this everything worked so that is great - good job!!!