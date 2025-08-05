library(tidyverse)

# Import data sets
performance <- read_csv("Student_Performance_CSV.csv")
demographics <- read_csv("Student_Demographics.csv")

# View basic structure
View(performance)
View(demographics)

# Remove duplicate rows
performance <- performance %>% distinct()
demographics <- demographics %>% distinct()
