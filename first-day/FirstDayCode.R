###DDS First Day: Why Data is an Artifact

#Along the way, you will see examples of loading data, 
#basic data exploration, introduction of data types, 
#and basic functions that are presented in the early R 
#activities in the course.

##Loading the Data
#Confirming type of data, dimensions, format

data <- read.csv("Group02.csv", header = TRUE, sep = ",")
# What you should remember: line 11 is how nearly all code in this class will start.
# We create a variable like "data", and use a function like read.csv() to store a file
# in memory.
# How you should practice:
#   - save a copy of this code with a new name
#   - change the name "data" and edit all of the code below to make the same plot
#   - download more files and change the file names to create new plots
#   - change "TRUE" to "FALSE" and see what happens
#   - read in data from other courses or projects and practice plotting 
#       - but make sure these files are in your working directory

head(data)
# What you should remember: head() gives us a preview of what is stored in our variable
# How you should practice: change the name "data" in line 11 and change it here

dim(data) # dim() tells us the dimensions of the data in our variable 
# our data has rows and columns - two dimensions
# we can access the information in a few ways:
data[1:10,] #first ten rows
data[1:7, 1] #first seven rows of the first column
data[1:3, 2] #first three rows of the second column
# What you should remember: Nearly every data set we work with will have two dimensions
# and they are accessed using square brackets
# How you should practice: 
#   - open the .csv with Excel, Numbers, or Google Sheets for comparison
#   - change the numbers above until you are used to thinking about rows, columns

class(data) #class() tells us how R has interpreted our data
# First, the entire data set - a data frame - which has two dimensions
class(data[,1]) #it can also tell us about one column
# What you should remember: sometimes R interprets our data in a way that we do not
# How you should practice:
#   - change the column number above

##Exploratory Data Analysis (EDA)
## (R as calculator)
mean(data$x)
mean(data[,1])
#What you should remember: you can access columns using $ and the column name
#How you should practice:
#   - save a copy of your data, change the column names, read it into memory, then plot

sd(data$x)
sd(data[,1])

plot(data$x, xlab = "Row in Spreadsheet")
#What you should remember: plots are going to get much more complicated this semester
#How you should practice:
#   - Change "Row in Spreadsheet" to "What is this?" and see how the plot changes

mean(data[,2])
mean(data$y)

sd(data[,2])
sd(data$y)

plot(data$y, xlab = "Row in Spreadsheet")

##Exploratory Data Visualization
plot(data$x, data$y)
#What you should remember: take nothing for granted in the dataverse
#How you should practice:
#   - Take Data Driven Societies this semester!