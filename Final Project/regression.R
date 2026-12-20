screentime_merged <- read.csv("./CSV/screentime_merged.csv")

fit_1 <- lm(screentime_min ~ weekday, data=screentime_merged)
fit_2 <- lm(screentime_min ~ weekday + weekend, data=screentime_merged)
fit_3 <- lm(screentime_min ~ weekday + weekend + breaks, data=screentime_merged)
fit_4 <- lm(screentime_min ~ weekday + weekend + breaks + excursions, data=screentime_merged)
fit_5 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework, data=screentime_merged)
fit_6 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework + social, data=screentime_merged)
fit_7 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework + social + ec, data=screentime_merged)
fit_8 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework + social + ec + exercise, data=screentime_merged)
fit_9 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework + social + ec + exercise + employment, data=screentime_merged)
fit_10 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework + social + ec + exercise + employment + exams, data=screentime_merged)
fit_11 <- lm(screentime_min ~ weekday + weekend + breaks + excursions + homework + social + ec + exercise + employment + exams + exam_db, data=screentime_merged)

library(modelsummary)
tab <- modelsummary(list(fit_1, fit_2, fit_3, fit_4, fit_5, fit_6, fit_7, fit_8, fit_9, fit_10, fit_11), 
             estimate  = "{estimate}{stars}",
             statistic = NULL,
             fmt       = 1,
             gof_map   = c("nobs", "r.squared", "adj.r.squared"),
             notes     = "* p<0.05   ** p<0.01   *** p<0.001",
             output    = "data.frame"
)
modelsummary(list(fit_1, fit_2, fit_3, fit_4, fit_5, fit_6, fit_7, fit_8, fit_9, fit_10, fit_11), 
                    estimate  = "{estimate}{stars}",
                    statistic = NULL,
                    fmt       = 1,
                    gof_map   = c("nobs", "r.squared", "adj.r.squared"),
                    notes     = "* p<0.05   ** p<0.01   *** p<0.001",
                    output    = "markdown"
)
write.csv(tab, "./CSV/regression_table.csv",row.names=FALSE)
