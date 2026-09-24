data <- read.csv("BrunswickEmploymentData2023.csv", header = TRUE, sep = ",")

age_data <- data[3:12, 1:5]

age_data$num_pct <- as.numeric(gsub("%", "", age_data$Brunswick.town..Cumberland.County..Maine..Labor.Force.Participation.Rate..Estimate))/100
age_data$num_moe <- as.numeric(gsub("±","",age_data$Brunswick.town..Cumberland.County..Maine..Labor.Force.Participation.Rate..Margin.of.Error))/100

plot(age_data$num_pct)
axis(side =1,at=seq(1,10,by=2), labels=age_data$Label..Grouping.)
?axis
?seq
