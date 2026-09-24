#We will explore data that can be found at this URL:
#https://data.census.gov/table/ACSST5Y2023.S2301?g=060XX00US2300508430_860XX00US04011
#Please download and open with Excel or Numbers

#### Getting Started with R - Day Two
#Remember to set your working directory:
#Top menu "Session" -> "Set working directory" -> "Choose directory"

data <- read.csv("BrunswickEmploymentData2023.csv", header = TRUE, sep = ",")
class(data)
dim(data)
head(data)
#What you should remember: line 9 is how nearly all code in this class will start.
# We create a variable like "data", and use a function like "read.csv" to store a file
# in memory.
# How you should practice:
#   - save a copy of this code with a new name
#   - change the filename of your data set and reload it
#   - change the name "data" and edit all of the code below to make the same plot

#Exploring more details of our data set
colnames(data) #function for printing column names (if any)
row.names(data) #function for printing row names (if any)

## The Big Question: Does R Understand Our Data the Way We Do??
class(data$Brunswick.town..Cumberland.County..Maine..Total..Estimate)
#What you should remember: 
# 1. The class function tells you what kind of data R has presumed is stored in a variable
# 2. The $ is the way to identify a column in a dataframe
# How you should practice:
#   - use the class() function to explore other columns and compare to how you read the data
#   - think about why R reads some numbers as characters
class(data$Brunswick.town..Cumberland.County..Maine..Total..Estimate)
## Creating a subset for cleaning and manipulation
age_data <- data[3:12,]
#What you should remember: 
# 1. R uses vectors for storing data and accessing subsets of data
# 2. Rows are listed first, columns after the comma for dataframes
# 3. The example takes rows 3 through 12 and all columns
# How you should practice:
#   - make other subsets of the data, create new variables, and new plots

#Let's see the average size of the age group populations in Brunswick
mean(age_data[,2])
#What you should remember: 

# R cannot perform mathematical calculations on vectors with character values
# How you should practice:
#   - get used to seeing the warning message created by this code and develop
#     a habit of checking that you and R agree about data types

age_data[,2] # look at those commas - character data!
gsub(",", "", age_data[,2]) #gsub takes 3 arguments to substitute characters in a vector
age_data$PopClean <- gsub(",", "", age_data[,2])
#What you should remember: 
# gsub can help you clean data
# "" is a blank/empty space
# The $ can also let you name a new column in your data
# How you should practice:
#   - change the comma argument to a different character and see what happens
#   - change the blank/empty space to something else and see what happens
#   - change the column number and compare results
#   - use $ to add new columns

mean(age_data$PopClean)
class(age_data$PopClean) #We still need R to see the data as numbers!

age_data$PopClean <- as.numeric(age_data$PopClean)
class(age_data$PopClean)
#What you should remember: 
# 1. You can tell R what kind of data is in a column
# 2. Add lines of code to check that the result is what you want
# How you should practice:
#   - use as.numeric to change cleaned and "raw" columns
#   - explore and compare the results (and errors) 
mean(age_data$PopClean)
plot(age_data$PopClean, xaxt = "n")
axis(1, at= seq(1, 10, by = 1), labels=age_data[,1])
#What you should remember: 
# 1. The class function tells you what kind of data R has presumed is stored in a variable
# 2. The $ is the way to identify a column in a dataframe
# 3. We can change defaults to axis text starting by setting initial plot labels to "n" for null
#     then calling the axis() function to provide a vector of labels
# How you should practice:
#   - create a new clean column to plot
#   - change the y axis label in the plot function by adding the option ylab = "Insert text"

age_data[,1]
#What you should remember: 
# Spaces, blanks (emptiness), and other invisible characters cause lots of problems
# How you should practice:
#   - Don't worry about this yet. We will have lots of practice later.
#   - Manually enter new labels by creating a new vector - c("16-19", "20-24",...)

## Let's explore a smaller data set and the margin of error
age_data_totals <- age_data[,1:3] #Be sure that you know what just happened here!

colnames(age_data_totals) <- c("AgeGroup", "EstimatedTotal", "MarginOfError")
#What you should remember: 
# 1. colnames() can also be used to set the column names
# 2. c() creates a vector
# How you should practice:
#   - change the column names and print age_data_totals
#   - explore what happens if you only have 2 or put more than 3 column names? why?  

age_data_totals$NumericEstTotal <- as.numeric(gsub(",", "", age_data_totals$EstimatedTotal))
age_data_totals$NumericMoE <- as.numeric(gsub("±", "", age_data_totals$MarginOfError))
# Be sure that you can explain what happened in the two lines above

## R as calculator - look for the minus sign below
age_data_totals$Min <- age_data_totals$NumericEstTotal-age_data_totals$NumericMoE
points(age_data_totals$Min, col = "red", pch = 2)
#What you should remember: 
# R will keep adding layers to a plot until you call the plot() function again
# How you should practice:
#   - make a max col and plot the points
#   - change the color and shape options

age_data_totals$Max <- age_data_totals$NumericEstTotal+age_data_totals$NumericMoE
points(age_data_totals$Max, col="green", pch = 16)

#R as filemaker
write.csv(age_data_totals, "AgeDataTotals.csv", row.names = FALSE)
#What you should remember:
# R can create text files and spreadsheets
# How you should practice:
#   - save the other data frames that we made with this script
#   - save newly created data frames and practice reading them into memory

