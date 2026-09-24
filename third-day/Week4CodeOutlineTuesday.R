#This week we are going to look at the following:
#which, grep, %in%
#Rank, sort, order
#Factors: factor(), levels(), relevel(); 
#Categorical data analysis with table() and prop.table(); 

#This data accompanies the activities on age brackets:
#It is a demonstration of how you can create your own data
#Synthetic data creation is an excellent use of LLMs!
#Create vectors of data:
ages <- c(18:64, 21:28)
mental_health <- c(45,48,51,55,58,62,65,61,58,54,50,47,44,42,40,38,36,35,34,33,32,31,30,29,28,27,26,25,24,23,22,21,20,19,18,17,16,15,14,13,12,11,10,9,8,7,6,58,54,50,47,44,42,40,38)
job_training <- c(89,92,85,79,71,63,58,55,52,48,45,42,38,35,33,31,30,29,28,28,27,27,26,26,25,25,24,24,23,23,22,22,21,21,20,20,19,19,18,18,17,17,16,16,15,15,14,89,92,85,79,71,63,58,55)
childcare_services <- c(12,15,18,22,28,35,42,48,55,61,68,74,78,80,82,83,84,82,80,77,74,71,68,65,62,59,56,52,48,44,40,36,32,28,24,20,16,14,12,10,8,6,5,4,3,2,2,32,28,24,20,16,14,12,10)
senior_services <- c(2,1,2,3,3,4,5,6,7,8,10,12,14,16,18,20,22,24,26,28,31,34,37,40,43,46,49,52,55,58,61,64,67,70,73,76,79,82,85,88,91,94,97,100,103,106,108,16,18,20,22,24,26,28,31)
housing_help <- c(52,44,44,41,40,36,30,30,28,29,27,25,26,27,27,28,28,30,32,34,36,37,39,40,42,43,45,47,50,52,55,57,60,62,65,67,70,70,71,71,72,72,72,71,71,70,70,71,71,72,72,72,71,71,70)
zip_codes <- c("04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04014", "04011", "04013", "04012", "04101", "04102", "04101", "04102", "04101", "04102", "04101", "04102")

# Create data frame
initial_data <- data.frame(age = ages, mental_health, job_training, childcare_services, senior_services, housing_help, zip_codes)
head(initial_data)

# As always, we need to clean the data. 
# We only want responses from certain zip codes: 04011, 04012, 04013, and 04014
# We do not want responses from zip codes 04101 or 04102.
# This is where the function grep() can help:
grep("040", initial_data$zip_codes)
initial_data$zip_codes[grep("040", initial_data$zip_codes)]
#What you should remember:
# 1. grep() looks for patterns, a bit like which()
# 2. grep() can find patterns within a word or number
# 3. it returns index positions where the match is present
# How you should practice:
#   - look for different patterns in the zip codes - look for the invalid ones
#   - apply grep to other data sets that we have used

#Alternatively we can use the %in% logical test:
which(initial_data$zip_codes %in% c("04011", "04012", "04013","04014"))
initial_data$zip_codes[which(initial_data$zip_codes %in% c("04011", "04012", "04013","04014"))]
#What you should remember:
# 1. which and %in% look for exact matches to a set of valid/TRUE conditions
# 2. the set should be a vector - that you create or that you type into parentheses
# How you should practice:
#   - look for the zip codes we do not want to keep
#   - look for other values in other columns

#How do we make our subset?
clean_data <- initial_data[1:47,]
summary(clean_data$age)

####The power is now in your hands to experiment with setting age brackets 
#We have to set our limits: 
# - note that 17 is not in our data - it is just a bookend
# - note that 65 is not in our data - it is just a bookend
age_breaks <- c(17, 21, 30, 45, 65)
bin1 <- cut(clean_data$age, age_breaks, labels=FALSE, include.lowest=FALSE)
#What you should remember:
# 1. The cut() function requires a vector of data and a vector of break points
# 2. It can include a vector of labels for the intervals
# How you should practice:
#   - Change the break points
#   - Cut different columns of data with custom break points

#Let's look at what cut just created:
table(bin1) #counts how many things are in each bin
data.frame(cbind(clean_data$age, bin1)) #shows which data is in which bin

#Here we create our labels for the intervals - expanding on bin1 code above
bin_labels <- c("18-21", "22-30", "31-45", "46-64")
bin2 <- cut(clean_data$age, age_breaks, labels=bin_labels, include.lowest=FALSE)
table(bin2)
data.frame(cbind(clean_data$age, bin2))

##Our variables bin1 and bin2 are actually a thing called factors
##even though they look like numbers
class(bin2)
levels(bin2)
as.character(bin2)
as.numeric(bin2)
#What you should remember:
# 1. Factors are actually really versatile for grouping and labeling data
# 2. They require practice to get familiar with their creation
# How you should practice:
#   - Complete the code below even if we don't finish during class!
#   - Cut other columns and create custom labels - see below

##We can now make a new column to help our analysis:
clean_data$age_label <- as.character(bin2)
head(clean_data)
aggregate(clean_data$mental_health, by=list(AgeGroup=clean_data$age_label), FUN=sum)
#Can you explain what just happened?

### How do we do this with a loop?
#create a storage variable
#determine the number of iterations (i for iteration!)
#note the variation here to skip the last iteration - our age_label column
#what happens during every iteration?
#store the result in the storage variable
#call all of the values in the storage variable together and bind them into a dataframe
#Create a barplot!
