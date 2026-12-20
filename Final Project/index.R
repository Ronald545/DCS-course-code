# Load all CSV files 
screentime_data <- read.csv("./CSV/DDS_Screentime_by_App.csv", sep=",")
daily_total_data <- read.csv("./CSV/DDS_Daily_Screentime_Totals.csv", sep=",") 
events_data <- read.csv("./CSV/Events_Data.csv")
exams_data <- read.csv("./CSV/Exams_Data.csv")

# loading all libraries
library("ggplot2")
library("stringr")
library("lubridate")

# converting time formats, hms to s 
st <- hms(daily_total_data$Total.screentime.for.that.day)
for (i in 1:length(st)) {
  daily_total_data$screentime_seconds[i] <- hour(st[i]) * 3600 + minute(st[i]) * 60 + second(st[i])
  daily_total_data$screentime_minutes[i] <- hour(st[i]) * 60 + minute(st[i]) + second(st[i])/60
}

# format the date so visualisation is more pleasant
d <- ymd(daily_total_data$Date)
for (i in 1:length(d)) {
  daily_total_data$df <- paste(day(d),month(d), sep="/")
}
daily_total_data$posixd <- as.POSIXct(daily_total_data$Date)
daily_total_data$dfo <- factor(daily_total_data$Day.of.the.week, levels=c("Friday", "Saturday", "Sunday", "Monday", "Tuesday","Wednesday","Thursday"), ordered=TRUE)

# data shape
# individual days
ggplot(data = daily_total_data, mapping = aes(x=posixd, y=screentime_seconds, fill=dfo)) + geom_col() + labs(x="Date", y="Screen Time in Seconds")+ guides(fill=guide_legend(title="Day of Week"))
ggplot(data = daily_total_data, mapping = aes(x=posixd, y=screentime_minutes, fill=dfo)) + geom_col() + labs(x="Date", y="Screen Time in Minutes")+ guides(fill=guide_legend(title="Day of Week"))

# removing outliers 
outliers_removed_data <- read.csv("./CSV/Outliers_removed.csv", sep=",") 
st <- hms(outliers_removed_data$Total.screentime.for.that.day)
for (i in 1:length(st)) {
  outliers_removed_data$screentime_seconds[i] <- hour(st[i]) * 3600 + minute(st[i]) * 60 + second(st[i])
  outliers_removed_data$screentime_minutes[i] <- hour(st[i]) * 60 + minute(st[i]) + second(st[i])/60
}
outliers_removed_data$df <- as.Date(outliers_removed_data$Date, format="%m/%d/%y")
ggplot(data = outliers_removed_data, mapping = aes(x=df, y=screentime_minutes, fill=Day.of.the.week)) + geom_col() + labs(x="Date", y="Screen Time in Minutes")+ guides(fill=guide_legend(title="Day of Week"))

mean(outliers_removed_data$screentime_minutes)
summary(outliers_removed_data$screentime_minutes)

# grouped by day of week
outliers_removed_data$dfo <- factor(outliers_removed_data$Day.of.the.week, levels=c("Monday", "Tuesday","Wednesday","Thursday", "Friday", "Saturday", "Sunday" ), ordered=TRUE)
ggplot(data = outliers_removed_data, mapping = aes(x=dfo, y=screentime_minutes, fill=dfo)) + geom_bar(position="dodge", stat="identity") + labs(x="Day of the week", y="Screen Time in Minutes") + guides(fill=guide_legend(title="Day of week"))

anomaly_one <- screentime_data[screentime_data$Date == "2026-09-25", ]
anomaly_two <- screentime_data[screentime_data$Date == "2026-09-28", ]
anomaly_three <- screentime_data[screentime_data$Date == "2026-10-27",]
normal_day <- screentime_data[screentime_data$Date == "2026-10-15",]

# investigating the main apps
main_apps <- screentime_data[screentime_data$Usage.by.Hours > 0.5,]
table(main_apps$App.Name)

library(forcats)
ggplot(data = main_apps, mapping = aes(x=fct_infreq(App.Name), y=Usage.by.Hours, fill=App.Name)) + geom_col() + labs(x="App", y="Screen Time in Hours") + guides(fill=guide_legend(title="App Name"))

main_app_list <- c("WhatsApp", "Instagram", "Safari", "Clock")
# investigating the secondary apps 
secondary_apps <- screentime_data[!(screentime_data$App.Name %in% main_app_list),]
secondary_apps_substantial <- secondary_apps[ secondary_apps$Usage.by.Minutes > 2, ]
table(secondary_apps_substantial$App.Name)

reorder(secondary_apps_substantial$App.Name, as.integer(secondary_apps_substantial$Usage.by.Minutes))

secondary_apps_substantial <- secondary_apps_substantial[secondary_apps_substantial$App.Name != "YouTube",]
ggplot(data = secondary_apps_substantial, mapping = aes(x=fct_infreq(App.Name, as.integer(Usage.by.Minutes)), y=Usage.by.Hours, fill=App.Category)) + geom_col(stat = "identity") + theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1)) + labs(x="App", y="Screen Time in Hours") + guides(fill=guide_legend(title="App Category"))

min_usage <- screentime_data[!(secondary_apps_substantial$App.Name %in% main_app_list),]
table(min_usage$App.Name)

sum(daily_total_data$screentime_minutes)/60
NROW(daily_total_data$screentime_minutes)
