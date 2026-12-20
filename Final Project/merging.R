library("lubridate")

activities <- read.csv("./CSV/Events_Data.csv")
exams <- read.csv("./CSV/Exams_Data.csv")
screen <- read.csv("./CSV/DDS_Daily_Screentime_Totals.csv")

exams$df <- as.Date(exams$Due.Date, format="%d/%m/%Y")
activities$df <- as.Date(activities$Date, format="%d/%m/%Y")
homework <- activities[activities$Type == "Homework",]
social <- activities[activities$Type == "Social",]
excursions <- activities[activities$Type == "Excursion",]
ec <- activities[activities$Type == "EC",]
employment <- activities[activities$Type == "Employment",]
exercise <- activities[activities$Type == "Exercise",]
breaks <- activities[activities$Type == "Break",] 

"""
screen$exams <- as.numeric(screen$Date %in% exams$df)
screen$exam_db <- as.numeric(screen$Date %in% (exams$df - 1))
screen$breaks <- as.numeric(screen$Date %in% breaks$df)
screen$excursions <- as.numeric(screen$Date %in% excursions$df)
screen$homework <- ifelse(screen$Date%in%homework$df ,homework$Minutes, 0)
screen$social <- ifelse(screen$Date%in%social$df ,social$Minutes, 0)
screen$ec <- ifelse(screen$Date%in%ec$df ,ec$Minutes, 0)
screen$employment <- ifelse(screen$Date%in%employment$df ,employment$Minutes, 0)
screen$exercise  <- ifelse(screen$Date%in%exercise$df ,exercise$Minutes, 0)
"""

screen$exams <- as.numeric(screen$Date %in% exams$df)
screen$exam_db <- as.numeric(screen$Date %in% (exams$df - 1))
screen$breaks <- as.numeric(screen$Date %in% breaks$df)
screen$excursions <- as.numeric(screen$Date %in% excursions$df)
screen$homework <- as.numeric(screen$Date%in%homework$df)
screen$social <- as.numeric(screen$Date%in%social$df)
screen$ec <- as.numeric(screen$Date%in%ec$df)
screen$employment <- as.numeric(screen$Date%in%employment$df)
screen$exercise  <- as.numeric(screen$Date%in%exercise$df)

weekdays <- c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday")
weekends <- c("Saturday", "Sunday")

screen$weekday <- ifelse(screen$Day.of.the.week %in% weekdays, 1, 0)
screen$weekend <- ifelse(screen$Day.of.the.week %in% weekends, 1, 0)

st <- hms(screen$Total.screentime.for.that.day)
for (i in 1:length(st)) {
  screen$screentime_seconds[i] <- hour(st[i]) * 3600 + minute(st[i]) * 60 + second(st[i])
  screen$screentime_min[i] <- screen$screentime_seconds[i] / 60
}

write.csv(screen, "./CSV/screentime_merged.csv", row.names = FALSE)

