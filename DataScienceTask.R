library(tidyverse)
library(dplyr)

data1 = read_csv("Student Performance.csv")
data2 = read_csv("Student Demo.csv")

# removing duplicate rows by name
data2.filtered = data2 %>% 
  distinct(Name, .keep_all = TRUE)
  View(data2.filtered)

#showing table where math marks is less than 50
math_grade = data1 %>%
  group_by(Name) %>% 
  filter(Math_Grade < 50) %>% 
  select(Name, Gender, Math_Grade, Attendance_Rate) %>%
  slice(1) %>% 
  ungroup()
view(math_grade)

#left joining datasets
merged_dataset = left_join(math_grade, data2.filtered, by="Name")
view(merged_dataset)

#boxplot
boxplot(merged_dataset$Math_Grade, main = "Boxplot of Math Grades", ylab = "Math Grade")
stats <- boxplot.stats(merged_dataset$Math_Grade)
stats
#IQR
Q1 <- quantile(merged_dataset$Math_Grade, 0.25, na.rm = TRUE)
Q3 <- quantile(merged_dataset$Math_Grade, 0.75, na.rm = TRUE)
iqr_value <- IQR(merged_dataset$Math_Grade, na.rm = TRUE)

lower_bound <- Q1 - 1.5 * iqr_value
upper_bound <- Q3 + 1.5 * iqr_value

outliers <- merged_dataset$Math_Grade < lower_bound | merged_dataset$Math_Grade > upper_bound
outlier_values <- merged_dataset$Math_Grade[outliers]
outlier_values

#count of socio-economic status who are low performance
merged_dataset %>% 
  group_by(Socioeconomic_Status) %>% 
  summarise(eco_count=n())

#count of socio-economic status in outliars
merged_dataset %>%
  filter(Math_Grade %in% outlier_values) %>%
  group_by(Socioeconomic_Status) %>%
  summarise(Outlier_Count = n())