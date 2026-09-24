# synthetic data
ages <- c(18:64, 21:28)
mental_health <- c(45,48,51,55,58,62,65,61,58,54,50,47,44,42,40,38,36,35,34,33,32,31,30,29,28,27,26,25,24,23,22,21,20,19,18,17,16,15,14,13,12,11,10,9,8,7,6,58,54,50,47,44,42,40,38)
job_training <- c(89,92,85,79,71,63,58,55,52,48,45,42,38,35,33,31,30,29,28,28,27,27,26,26,25,25,24,24,23,23,22,22,21,21,20,20,19,19,18,18,17,17,16,16,15,15,14,89,92,85,79,71,63,58,55)
childcare_services <- c(12,15,18,22,28,35,42,48,55,61,68,74,78,80,82,83,84,82,80,77,74,71,68,65,62,59,56,52,48,44,40,36,32,28,24,20,16,14,12,10,8,6,5,4,3,2,2,32,28,24,20,16,14,12,10)
senior_services <- c(2,1,2,3,3,4,5,6,7,8,10,12,14,16,18,20,22,24,26,28,31,34,37,40,43,46,49,52,55,58,61,64,67,70,73,76,79,82,85,88,91,94,97,100,103,106,108,16,18,20,22,24,26,28,31)
housing_help <- c(52,44,44,41,40,36,30,30,28,29,27,25,26,27,27,28,28,30,32,34,36,37,39,40,42,43,45,47,50,52,55,57,60,62,65,67,70,70,71,71,72,72,72,71,71,70,70,71,71,72,72,72,71,71,70)
zip_codes <- c("04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04101", "04102", "04101", "04102", "04101", "04102", "04101", "04102")

# intializing variable
initial_data <- data.frame(age = ages, mental_health, job_training, childcare_services, senior_services, housing_help, zip_codes)
head(initial_data)

#cleaning data to exclude postcodes that don't start with 040
grep("040", initial_data$zip_codes)
cleaned_data <- initial_data[1:47,]

summary(cleaned_data)

# defining breakpoint variables and names 
break_points <- c(17, 24,  34, 44, 54,64)
break_lables <- c("18-24","25-34","35-44", "45-54","54-65")

# breaking up data frame into several categories
cut_data <- cut(cleaned_data$age, break_points, labels=break_lables, include.lowest= FALSE)
table(cut_data)
categorised_data <- data.frame(cbind(cleaned_data$age, cut_data))

levels(cut_data)
cleaned_data$age_label <- as.character(cut_data)

# aggregation calculations based on age-categories 
mental_health_data <- aggregate(clean_data$mental_health, by=list(AgeGroup=cleaned_data$age_label), FUN=sum) 
mental_health_data$issue <- "mental health"

childcare_services_data <- aggregate(clean_data$childcare_services, by=list(AgeGroup=cleaned_data$age_label), FUN=sum)
childcare_services_data$issue <- "childcare services"

job_training_data <- aggregate(clean_data$job_training, by=list(AgeGroup=cleaned_data$age_label), FUN=sum)
job_training_data$issue <- "job training"

senior_services_data <- aggregate(clean_data$senior_services, by=list(AgeGroup=cleaned_data$age_label), FUN=sum)
senior_services_data$issue <- "senior services"

housing_help_data <- aggregate(clean_data$housing_help, by=list(AgeGroup=cleaned_data$age_label), FUN=sum)
housing_help_data$issue <- "housing help"

presentation_data <- rbind(mental_health_data, childcare_services_data, job_training_data, senior_services_data, housing_help_data)

library(ggplot2)
ggplot(presentation_data, aes(x=AgeGroup, y=x, fill=issue)) + geom_bar(position="stack", stat="identity")
