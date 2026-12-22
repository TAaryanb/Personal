# ==============================================================================
# R PRACTICE QUESTIONS - QUESTIONS (comments) AND ANSWERS (R code)
# ==============================================================================
library(dplyr)
library(ggplot2)


# ==============================================================================
# SHORT NOTES
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. Data Frame and Tibble
# ------------------------------------------------------------------------------
df <- data.frame(Name = c("Asha", "Ravi", "Meena"), Marks = c(78, 85, 91))   # data frame
df
str(df)
tb <- tibble::tibble(Name = c("Asha", "Ravi"), Marks = c(78, 85),
                     Grace = Marks + 5)                                      # tibble: can use a column just made
tb

# ------------------------------------------------------------------------------
# 2. Vector vs Matrix
# ------------------------------------------------------------------------------
v <- c(78, 85, 91)                 # vector: 1-D, same type
v[2]
length(v)
m <- matrix(c(78, 85, 91, 66, 72, 80), nrow = 3, ncol = 2)   # matrix: 2-D, same type
m
m[2, 1]
dim(m)

# ------------------------------------------------------------------------------
# 3. IQR method for detecting outliers
# ------------------------------------------------------------------------------
x <- c(12, 15, 14, 10, 13, 16, 11, 60)
Q1 <- quantile(x, 0.25)
Q3 <- quantile(x, 0.75)
iqr <- IQR(x)                      # IQR = Q3 - Q1
lower <- Q1 - 1.5 * iqr
upper <- Q3 + 1.5 * iqr
x[x < lower | x > upper]           # outliers
boxplot(x, horizontal = TRUE, main = "Outlier shown as a dot")

# ------------------------------------------------------------------------------
# 4. Operators in R
# ------------------------------------------------------------------------------
17 + 5; 17 - 5; 17 * 5; 17 / 5; 2 ^ 3      # arithmetic
17 %% 5                                    # remainder
17 %/% 5                                   # integer division
5 > 3; 5 == 3; 5 != 3                      # relational
TRUE & FALSE; TRUE | FALSE; !TRUE          # logical
a <- 10; 20 -> b                           # assignment
3 %in% c(1, 3, 5)                          # special: membership
1:5                                        # special: sequence

# ------------------------------------------------------------------------------
# 5. str() and summary()
# ------------------------------------------------------------------------------
str(PlantGrowth)                   # structure: type of each column, first values
summary(PlantGrowth)               # min, Q1, median, mean, Q3, max / counts of factor levels

# ------------------------------------------------------------------------------
# 6. Factor and Character vector
# ------------------------------------------------------------------------------
dept_chr <- c("CS", "IT", "CS", "ENTC")    # character vector
dept_fac <- factor(dept_chr)               # factor (categories with levels)
class(dept_chr); class(dept_fac)
levels(dept_fac)
table(dept_fac)

# ------------------------------------------------------------------------------
# 7. head(), tail() and View()
# ------------------------------------------------------------------------------
head(mtcars)                       # first 6 rows
head(mtcars, 3)
tail(mtcars, 3)                    # last rows
# View(mtcars)                     # opens spreadsheet viewer in RStudio

# ------------------------------------------------------------------------------
# 8. Standardization and Normalization
# ------------------------------------------------------------------------------
mk <- c(40, 55, 60, 70, 95)
z  <- (mk - mean(mk)) / sd(mk)               # standardization (z-score): mean 0, sd 1
z2 <- as.numeric(scale(mk))                  # same using scale()
nm <- (mk - min(mk)) / (max(mk) - min(mk))   # normalization (min-max): range 0 to 1
data.frame(marks = mk, z = round(z, 3), normalized = round(nm, 3))

# ------------------------------------------------------------------------------
# 9. Correlation and Covariance
# ------------------------------------------------------------------------------
hrs <- c(2, 4, 5, 7, 8, 10)
mks <- c(45, 55, 60, 70, 74, 88)
cov(hrs, mks)                      # direction (depends on units)
cor(hrs, mks)                      # direction + strength, between -1 and +1

# ------------------------------------------------------------------------------
# 10. ggplot2 components
# ------------------------------------------------------------------------------
ggplot(data = mtcars, aes(x = wt, y = mpg, colour = factor(cyl))) +   # data + aesthetics
  geom_point() +                                                      # geometry
  geom_smooth(method = "lm", se = FALSE) +                            # statistics
  scale_y_continuous(limits = c(10, 35)) +                            # scale
  facet_wrap(~ am) +                                                  # facets
  labs(title = "Weight vs MPG", x = "Weight", y = "MPG", colour = "Cylinders") +   # labels
  theme_minimal()                                                     # theme

# ------------------------------------------------------------------------------
# 11. Chi-square test
# ------------------------------------------------------------------------------
tab <- matrix(c(30, 20, 15, 35), nrow = 2,
              dimnames = list(Gender = c("Male", "Female"), Pref = c("Maths", "Arts")))
chisq.test(tab)                                        # test of independence
chisq.test(c(36, 24, 30, 30), p = rep(0.25, 4))        # goodness of fit

# ------------------------------------------------------------------------------
# 12. arrange() and filter()
# ------------------------------------------------------------------------------
mtcars %>% filter(mpg > 25, hp < 100)       # keep rows meeting conditions
mtcars %>% arrange(hp)                      # ascending
mtcars %>% arrange(desc(hp))                # descending

# ------------------------------------------------------------------------------
# 13. summarise() and group_by()
# ------------------------------------------------------------------------------
mtcars %>% summarise(avg_mpg = mean(mpg), cars = n())
mtcars %>% group_by(cyl) %>% summarise(avg_mpg = mean(mpg), cars = n())

# ------------------------------------------------------------------------------
# 14. Aesthetic mapping (aes) in ggplot2
# ------------------------------------------------------------------------------
ggplot(mtcars, aes(x = wt, y = mpg, colour = factor(cyl), size = hp)) +
  geom_point()

# ------------------------------------------------------------------------------
# 15. Purpose of labs()
# ------------------------------------------------------------------------------
ggplot(mtcars, aes(hp, mpg)) + geom_point() +
  labs(title = "Mileage vs Horsepower", subtitle = "mtcars data",
       x = "Horsepower", y = "Miles per gallon", caption = "Source: mtcars")

# ------------------------------------------------------------------------------
# 16. Purpose of facet_wrap()
# ------------------------------------------------------------------------------
ggplot(mtcars, aes(wt, mpg)) + geom_point() + facet_wrap(~ cyl)

# ------------------------------------------------------------------------------
# 17. geom_smooth()
# ------------------------------------------------------------------------------
ggplot(mtcars, aes(hp, mpg)) + geom_point() +
  geom_smooth(method = "lm")       # straight trend line with confidence band


# ==============================================================================
# Q2. dplyr WITH BUILT-IN DATASETS
# ==============================================================================

# ------------------------------------------------------------------------------
# Question 1: mtcars dataset
# ------------------------------------------------------------------------------
data(mtcars)

# a) Using filter(), display cars with mpg greater than 20.
mtcars %>% filter(mpg > 20)

# b) Using arrange(), sort the dataset in ascending and descending order of hp.
mtcars %>% arrange(hp)
mtcars %>% arrange(desc(hp))

# c) Using distinct(), display the unique cylinder categories (cyl).
mtcars %>% distinct(cyl)

# d) Using rename(), rename mpg -> Miles_Per_Gallon, hp -> Horsepower, wt -> Weight.
mtcars_new <- mtcars %>% rename(Miles_Per_Gallon = mpg, Horsepower = hp, Weight = wt)
head(mtcars_new)

# e) Using summarise(), calculate average mpg, maximum hp and minimum wt.
mtcars %>% summarise(avg_mpg = mean(mpg), max_hp = max(hp), min_wt = min(wt))

# f) Using group_by(cyl) and summarise(), calculate average mpg for each cylinder category.
mtcars %>% group_by(cyl) %>% summarise(avg_mpg = mean(mpg))

# ------------------------------------------------------------------------------
# Question 2: airquality dataset
# ------------------------------------------------------------------------------
data(airquality)

# a) Using filter(), display observations where Temp > 80.
airquality %>% filter(Temp > 80)

# b) Using arrange(), sort the dataset in ascending and descending order of Wind.
airquality %>% arrange(Wind)
airquality %>% arrange(desc(Wind))

# c) Using distinct(), display the unique Month categories.
airquality %>% distinct(Month)

# d) Using rename(), rename Ozone -> Ozone_Level, Solar.R -> Solar_Radiation, Temp -> Temperature.
aq_new <- airquality %>% rename(Ozone_Level = Ozone, Solar_Radiation = Solar.R, Temperature = Temp)
head(aq_new)

# e) Using summarise(), calculate average Temp, maximum Wind and minimum Solar.R
#    (handle missing values if necessary).
airquality %>% summarise(avg_temp = mean(Temp, na.rm = TRUE),
                         max_wind = max(Wind, na.rm = TRUE),
                         min_solar = min(Solar.R, na.rm = TRUE))

# f) Using group_by(Month) and summarise(), calculate average Temp for each month.
airquality %>% group_by(Month) %>% summarise(avg_temp = mean(Temp, na.rm = TRUE))

# ------------------------------------------------------------------------------
# Question 3: PlantGrowth dataset
# ------------------------------------------------------------------------------
data(PlantGrowth)

# a) Using filter(), display plants with weight greater than 5.0.
PlantGrowth %>% filter(weight > 5.0)

# b) Using arrange(), sort the dataset in ascending and descending order of weight.
PlantGrowth %>% arrange(weight)
PlantGrowth %>% arrange(desc(weight))

# c) Using distinct(), display the unique group categories.
PlantGrowth %>% distinct(group)

# d) Using rename(), rename weight -> Plant_Weight, group -> Treatment_Group.
pg_new <- PlantGrowth %>% rename(Plant_Weight = weight, Treatment_Group = group)
head(pg_new)

# e) Using summarise(), calculate average, maximum and minimum weight.
PlantGrowth %>% summarise(avg_weight = mean(weight), max_weight = max(weight), min_weight = min(weight))

# f) Using group_by(group) and summarise(), calculate average weight for each treatment group.
PlantGrowth %>% group_by(group) %>% summarise(avg_weight = mean(weight))


# ==============================================================================
# CHAPTER 3: DATA VISUALIZATION
# ==============================================================================

# ------------------------------------------------------------------------------
# Question 1: Car Performance Analysis (mtcars)
# ------------------------------------------------------------------------------
# 1. Histogram to examine the distribution of vehicle mileage (mpg).
ggplot(mtcars, aes(x = mpg)) +
  geom_histogram(binwidth = 3, fill = "steelblue", colour = "white") +
  labs(title = "Distribution of Mileage", x = "Miles per gallon", y = "Number of cars")

# 2. Boxplot to compare mileage across cylinder categories.
ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot() +
  labs(title = "Mileage by Cylinders", x = "Cylinders", y = "Miles per gallon", fill = "Cylinders")

# 3. Bar chart showing the frequency of cars by cylinder type.
ggplot(mtcars, aes(x = factor(cyl))) +
  geom_bar(fill = "darkorange") +
  labs(title = "Number of Cars by Cylinders", x = "Cylinders", y = "Count")

# 4. Scatterplot to analyze the relationship between horsepower and mileage.
ggplot(mtcars, aes(x = hp, y = mpg)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Horsepower vs Mileage", x = "Horsepower", y = "Miles per gallon")

# 5. Five observations (supporting numbers)
summary(mtcars$mpg)                      # mileage range and centre
tapply(mtcars$mpg, mtcars$cyl, median)   # mileage falls as cylinders increase
table(mtcars$cyl)                        # 8-cylinder cars are most common
cor(mtcars$hp, mtcars$mpg)               # strong negative relationship

# ------------------------------------------------------------------------------
# Question 2: Student Academic Performance
# ------------------------------------------------------------------------------
students <- data.frame(
  Student = c("A", "B", "C", "D", "E", "F", "G", "H"),
  Department = c("CS", "IT", "CS", "ENTC", "IT", "CS", "ENTC", "IT"),
  Maths = c(85, 72, 90, 65, 78, 95, 60, 82),
  Physics = c(80, 68, 88, 70, 75, 92, 62, 85),
  Programming = c(95, 80, 92, 72, 85, 98, 65, 90))

# 1. Histogram of Mathematics marks.
ggplot(students, aes(x = Maths)) +
  geom_histogram(binwidth = 10, fill = "steelblue", colour = "white") +
  labs(title = "Distribution of Maths Marks", x = "Maths", y = "Number of students")

# 2. Boxplot comparing Mathematics marks across departments.
ggplot(students, aes(x = Department, y = Maths, fill = Department)) +
  geom_boxplot() +
  labs(title = "Maths Marks by Department", x = "Department", y = "Maths")

# 3. Bar chart showing number of students in each department.
ggplot(students, aes(x = Department)) +
  geom_bar(fill = "darkorange") +
  labs(title = "Students per Department", x = "Department", y = "Count")

# 4. Scatterplot of Mathematics vs Programming marks.
ggplot(students, aes(x = Maths, y = Programming)) +
  geom_point(size = 3) +
  labs(title = "Maths vs Programming", x = "Maths", y = "Programming")

# 5. Five observations (supporting numbers)
summary(students$Maths)
aggregate(Maths ~ Department, data = students, FUN = mean)
table(students$Department)
cor(students$Maths, students$Programming)

# ------------------------------------------------------------------------------
# Question 3: Retail Sales Analysis
# ------------------------------------------------------------------------------
sales <- data.frame(
  Month = c("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jan", "Feb", "Mar", "Apr", "May", "Jun"),
  Category = c(rep("Electronics", 6), rep("Clothing", 6)),
  Sales = c(45000, 52000, 48000, 60000, 65000, 70000, 30000, 35000, 32000, 40000, 42000, 50000),
  Units = c(45, 52, 48, 60, 65, 70, 60, 70, 64, 80, 84, 100))
sales$Month <- factor(sales$Month, levels = c("Jan", "Feb", "Mar", "Apr", "May", "Jun"))

# 1. Line graph showing monthly sales trend for both categories.
ggplot(sales, aes(x = Month, y = Sales, colour = Category, group = Category)) +
  geom_line() + geom_point() +
  labs(title = "Monthly Sales Trend", x = "Month", y = "Sales")

# 2. Bar chart comparing total sales of Electronics and Clothing.
ggplot(sales, aes(x = Category, y = Sales, fill = Category)) +
  geom_col() +
  labs(title = "Total Sales by Category", x = "Category", y = "Total sales")

# 3. Histogram showing distribution of sales.
ggplot(sales, aes(x = Sales)) +
  geom_histogram(binwidth = 10000, fill = "steelblue", colour = "white") +
  labs(title = "Distribution of Sales", x = "Sales", y = "Count")

# 4. Scatterplot of units sold vs sales revenue.
ggplot(sales, aes(x = Units, y = Sales, colour = Category)) +
  geom_point(size = 3) +
  labs(title = "Units Sold vs Sales", x = "Units", y = "Sales")

# 5. Five observations (supporting numbers)
aggregate(Sales ~ Category, data = sales, FUN = sum)
aggregate(Sales ~ Month, data = sales, FUN = sum)
cor(sales$Units, sales$Sales)

# ------------------------------------------------------------------------------
# Question 4: Healthcare Data Analysis
# ------------------------------------------------------------------------------
patients <- data.frame(
  Age = c(22, 25, 30, 35, 40, 45, 50, 55, 60, 65),
  Gender = c("Male", "Female", "Male", "Female", "Male", "Female", "Male", "Female", "Male", "Female"),
  BP = c(110, 115, 118, 125, 130, 135, 140, 145, 150, 155),
  Cholesterol = c(160, 170, 175, 180, 190, 195, 210, 220, 230, 245))

# 1. Histogram of patient ages.
ggplot(patients, aes(x = Age)) +
  geom_histogram(binwidth = 10, fill = "steelblue", colour = "white") +
  labs(title = "Distribution of Age", x = "Age", y = "Count")

# 2. Boxplot comparing blood pressure across gender.
ggplot(patients, aes(x = Gender, y = BP, fill = Gender)) +
  geom_boxplot() +
  labs(title = "Blood Pressure by Gender", x = "Gender", y = "BP")

# 3. Scatterplot of age vs blood pressure.
ggplot(patients, aes(x = Age, y = BP)) +
  geom_point(size = 3) + geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Age vs Blood Pressure", x = "Age", y = "BP")

# 4. Scatterplot of blood pressure vs cholesterol.
ggplot(patients, aes(x = BP, y = Cholesterol)) +
  geom_point(size = 3) + geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Blood Pressure vs Cholesterol", x = "BP", y = "Cholesterol")

# 5. Five observations (supporting numbers)
summary(patients$Age)
aggregate(BP ~ Gender, data = patients, FUN = median)
cor(patients$Age, patients$BP)
cor(patients$BP, patients$Cholesterol)

# ------------------------------------------------------------------------------
# Scenario questions: which graph? (answer = graph type + code template)
# ------------------------------------------------------------------------------
# 1. Supermarket: relationship between amount spent and number of items purchased.
#    Answer: Scatterplot (shows direction, strength, outliers).
# ggplot(df, aes(x = Items, y = Amount)) + geom_point() + geom_smooth(method = "lm")

# 2. College: compare salary distribution in Computer Science, Mechanical and Civil.
#    Answer: Side-by-side boxplot (median, spread, outliers per department).
# ggplot(df, aes(x = Department, y = Salary)) + geom_boxplot()

# 3. Company: quarterly revenue for five years (trend, seasonality, fluctuations).
#    Answer: Line graph.
# ggplot(df, aes(x = Quarter, y = Revenue, group = 1)) + geom_line() + geom_point()

# 4. Insurance: identify unusually high or low claim amounts.
#    Answer: Boxplot (points beyond whiskers = outliers, Q1 - 1.5*IQR / Q3 + 1.5*IQR).
# ggplot(df, aes(y = Claim_Amount)) + geom_boxplot()

# 5. Company: relationship between employee experience and salary.
#    Answer: Scatterplot with trend line.
# ggplot(df, aes(x = Experience, y = Salary)) + geom_point() + geom_smooth(method = "lm")

# 6. School: compare marks of students in four sections.
#    Answer: Side-by-side boxplot (median, spread, min/max, outliers).
# ggplot(df, aes(x = Section, y = Marks)) + geom_boxplot()

# 7. Hospital: monthly OPD patients over two years (trend, seasonal pattern).
#    Answer: Line graph.
# ggplot(df, aes(x = Month, y = Patients, colour = Year, group = Year)) + geom_line()

# 8. Bank: distribution of loan amounts and unusually high loans.
#    Answer: Histogram (distribution / skewness) + Boxplot (outliers).
# ggplot(df, aes(x = Loan_Amount)) + geom_histogram(bins = 20)
# ggplot(df, aes(y = Loan_Amount)) + geom_boxplot()


# ==============================================================================
# CHAPTER 4: GENERAL STATISTICS
# ==============================================================================

# ------------------------------------------------------------------------------
# Q1. Complaints over 12 days: 4, 6, 5, 8, 6, 7, 5, 9, 6, 4, 7, 11.
#     Calculate mean, median and mode using R.
# ------------------------------------------------------------------------------
complaints <- c(4, 6, 5, 8, 6, 7, 5, 9, 6, 4, 7, 11)
mean(complaints)
median(complaints)
freq <- table(complaints)
mode_value <- as.numeric(names(freq)[freq == max(freq)])
mode_value

# ------------------------------------------------------------------------------
# Q2. Marks: 42, 55, 61, 48, 75, 68, 55, 82, 90, 73.
# ------------------------------------------------------------------------------
marks <- c(42, 55, 61, 48, 75, 68, 55, 82, 90, 73)

# a) Arrange the marks in ascending order.
sort(marks)

# b) Find Q1, Q2 (median) and Q3 using quantile().
quantile(marks, probs = c(0.25, 0.50, 0.75))

# c) Determine the rank of the student who scored 82.
rank(marks)[marks == 82]          # rank 1 = lowest
rank(-marks)[marks == 82]         # rank 1 = highest

# d) Calculate the 75th percentile and interpret it.
quantile(marks, 0.75)             # 75% of students scored at or below this value

# ------------------------------------------------------------------------------
# Q3. Dataset A: 10, 12, 13, 14, 15, 16, 18;  Dataset B: 5, 7, 8, 9, 10, 11, 35.
#     Calculate mean and median and determine the type of skewness.
# ------------------------------------------------------------------------------
A <- c(10, 12, 13, 14, 15, 16, 18)
B <- c(5, 7, 8, 9, 10, 11, 35)
c(mean = mean(A), median = median(A))     # mean = median -> symmetric
c(mean = mean(B), median = median(B))     # mean > median -> positive (right) skew
skew <- function(x) mean((x - mean(x))^3) / (sqrt(mean((x - mean(x))^2)))^3
skew(A)
skew(B)

# ------------------------------------------------------------------------------
# Q4. Advertising expenditure (X) and weekly sales (Y).
# ------------------------------------------------------------------------------
# a) Create a data frame.
ad <- data.frame(Week = 1:5, X = c(2, 4, 5, 7, 8), Y = c(10, 13, 15, 18, 20))
ad

# b) Compute the sample covariance.
cov(ad$X, ad$Y)

# c) Compute Pearson's correlation coefficient.
cor(ad$X, ad$Y)

# d) Interpret the direction and strength of the relationship.
#    Positive covariance -> positive direction; r close to +1 -> very strong linear relationship.
plot(ad$X, ad$Y, xlab = "Advertising (X)", ylab = "Sales (Y)", pch = 19)

# e) Conclusion: higher advertising expenditure is associated with higher weekly sales.

# ------------------------------------------------------------------------------
# Q5. Battery life (claim = 10 hours), alpha = 0.05.
# ------------------------------------------------------------------------------
battery <- c(9.5, 10.2, 9.8, 10.5, 9.7, 10.1, 9.6, 10.0)

# a) State the null and alternative hypotheses.
#    H0: mu = 10    H1: mu != 10

# b) Identify the appropriate statistical test and justify.
#    One-sample t-test: one sample mean vs a fixed value, sigma unknown, small n.

# c) Write R code to compute test statistic, degrees of freedom and p-value.
t.test(battery, mu = 10)

# d) Interpret the result.
#    p > 0.05 -> do not reject H0: mean battery life does not differ from 10 hours.

# ------------------------------------------------------------------------------
# Q6. Teaching methods A and B, alpha = 0.05.
# ------------------------------------------------------------------------------
method_A <- c(72, 75, 78, 74, 71, 77)
method_B <- c(80, 82, 79, 85, 81, 83)

# a) Formulate the hypotheses.
#    H0: muA = muB    H1: muA != muB

# b) Identify the appropriate statistical test.
#    Two independent sample t-test (Welch).

# c) Write R code to perform the test.
t.test(method_A, method_B)                     # Welch (default)
t.test(method_A, method_B, var.equal = TRUE)   # Student (pooled)

# d) Interpret the result.
#    p < 0.05 -> reject H0: mean scores differ; Method B gives higher scores.

# ------------------------------------------------------------------------------
# Q7. Productivity before and after training, alpha = 0.05.
# ------------------------------------------------------------------------------
before <- c(60, 62, 58, 65, 63, 61)
after  <- c(65, 66, 62, 70, 67, 64)

# a) Explain why a paired t-test is appropriate.
#    Same employees measured twice -> observations are paired (dependent).

# b) State the hypotheses for the paired differences.
#    H0: mu_d = 0    H1: mu_d != 0   (d = after - before)

# c) Write R code to perform the test.
d <- after - before
d
t.test(after, before, paired = TRUE)

# d) Interpret whether training significantly changes productivity.
#    p < 0.05 -> reject H0: training significantly increases productivity.

# ------------------------------------------------------------------------------
# Q8. 132 of 200 customers satisfied; claim = 60%; test if MORE than 60%, alpha = 0.05.
# ------------------------------------------------------------------------------
# a) Formulate the hypotheses.
#    H0: p = 0.60    H1: p > 0.60

# b) Write R code to compute the test statistic and p-value.
prop.test(x = 132, n = 200, p = 0.60, alternative = "greater", correct = FALSE)
p_hat <- 132 / 200
z <- (p_hat - 0.60) / sqrt(0.60 * 0.40 / 200)
z
pnorm(z, lower.tail = FALSE)

# c) Draw the statistical conclusion.
#    p < 0.05 -> reject H0: more than 60% of customers are satisfied.

# ------------------------------------------------------------------------------
# Q9. Design A: 120 of 300 converted; Design B: 150 of 320 converted, alpha = 0.05.
# ------------------------------------------------------------------------------
# a) Formulate the hypotheses.
#    H0: pA = pB    H1: pA != pB

# b) Identify the appropriate statistical test.
#    Two-proportion z-test.

# c) Write R code to perform the test.
prop.test(x = c(120, 150), n = c(300, 320), correct = FALSE)

# d) Interpret the result.
#    p > 0.05 -> do not reject H0: no significant difference between the designs.

# ------------------------------------------------------------------------------
# Q10. Learning mode (Online / Classroom) and year of study, alpha = 0.05.
# ------------------------------------------------------------------------------
# a) Formulate the hypotheses.
#    H0: learning mode and year of study are independent
#    H1: learning mode and year of study are associated

# b) Identify the appropriate statistical test.
#    Chi-square test of independence.

tab <- matrix(c(35, 25,
                28, 32,
                22, 38), nrow = 3, byrow = TRUE,
              dimnames = list(Year = c("First", "Second", "Third"), Mode = c("Online", "Classroom")))
tab

# c) Calculate the expected frequencies.
res <- chisq.test(tab)
res$expected

# d) Compute the chi-square statistic, degrees of freedom and p-value.
res

# e) Interpret the result.
#    p = 0.059 > 0.05 -> do not reject H0: no significant association at the 5% level.

# ------------------------------------------------------------------------------
# Q11. Beverage preference: Tea 36, Coffee 24, Juice 30, Milkshake 30; alpha = 0.05.
# ------------------------------------------------------------------------------
# a) Formulate the hypotheses.
#    H0: all four beverages are equally preferred (p = 0.25 each)
#    H1: the beverages are not equally preferred

# b) Identify the appropriate statistical test.
#    Chi-square goodness-of-fit test.

# d) Write R code to compute the chi-square statistic, degrees of freedom and p-value.
observed <- c(Tea = 36, Coffee = 24, Juice = 30, Milkshake = 30)
gof <- chisq.test(observed, p = c(0.25, 0.25, 0.25, 0.25))
gof
gof$expected

# e) Interpret the result.
#    p > 0.05 -> do not reject H0: preferences are equally distributed.


# ==============================================================================
# CHAPTER 5: ANOVA AND REGRESSION
# ==============================================================================

# ---------------------------------- ONE-WAY ANOVA -----------------------------

# ------------------------------------------------------------------------------
# Dataset 1: Comparing Machine Learning Model Accuracy
# H0: The mean accuracy of all three algorithms is equal.
# H1: At least one algorithm has a different mean accuracy.
# ------------------------------------------------------------------------------
# (Example data with the described structure; replace with read.csv("your_file.csv") if given)
df <- data.frame(
  Algorithm = factor(rep(c("Algo_A", "Algo_B", "Algo_C"), each = 10)),
  Accuracy = c(82.6, 85.8, 87.0, 84.0, 82.3, 84.9, 86.0, 87.2, 82.6, 82.4,
        89.4, 88.9, 91.1, 90.0, 87.8, 87.5, 93.1, 87.4, 86.4, 85.7,
        82.2, 82.4, 81.1, 81.8, 82.7, 83.7, 84.7, 82.5, 77.5, 83.8))

df %>% group_by(Algorithm) %>% summarise(n = n(), mean = mean(Accuracy), sd = sd(Accuracy))

ggplot(df, aes(x = Algorithm, y = Accuracy, fill = Algorithm)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "Accuracy by Algorithm", x = "Algorithm", y = "Accuracy")

fit <- aov(Accuracy ~ Algorithm, data = df)
summary(fit)                                   # F value and Pr(>F): p < 0.05 -> reject H0
TukeyHSD(fit)                                  # which pairs differ (if ANOVA is significant)
shapiro.test(residuals(fit))                   # normality of residuals
bartlett.test(Accuracy ~ Algorithm, data = df)       # equal variances


# ------------------------------------------------------------------------------
# Dataset 2: Comparing Training Methods
# H0: Mean performance scores are equal across all three training methods.
# H1: At least one training method has a different mean performance score.
# ------------------------------------------------------------------------------
# (Example data with the described structure; replace with read.csv("your_file.csv") if given)
df <- data.frame(
  Method = factor(rep(c("Online", "Classroom", "Hybrid"), each = 10)),
  Score = c(63.0, 71.0, 69.0, 68.0, 75.0, 70.0, 69.0, 79.0, 68.0, 64.0,
        67.0, 71.0, 77.0, 78.0, 80.0, 83.0, 83.0, 77.0, 81.0, 77.0,
        77.0, 84.0, 81.0, 79.0, 90.0, 84.0, 78.0, 80.0, 92.0, 79.0))

df %>% group_by(Method) %>% summarise(n = n(), mean = mean(Score), sd = sd(Score))

ggplot(df, aes(x = Method, y = Score, fill = Method)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "Score by Method", x = "Method", y = "Score")

fit <- aov(Score ~ Method, data = df)
summary(fit)                                   # F value and Pr(>F): p < 0.05 -> reject H0
TukeyHSD(fit)                                  # which pairs differ (if ANOVA is significant)
shapiro.test(residuals(fit))                   # normality of residuals
bartlett.test(Score ~ Method, data = df)       # equal variances


# ------------------------------------------------------------------------------
# Dataset 3: Comparing Data Augmentation Techniques
# H0: Mean F1-scores are equal for all three augmentation techniques.
# H1: At least one technique has a different mean F1-score.
# ------------------------------------------------------------------------------
# (Example data with the described structure; replace with read.csv("your_file.csv") if given)
df <- data.frame(
  Technique = factor(rep(c("Rotation", "Flipping", "Colour_Jitter"), each = 10)),
  F1 = c(0.818, 0.85, 0.804, 0.784, 0.826, 0.833, 0.829, 0.831, 0.819, 0.809,
        0.816, 0.827, 0.824, 0.85, 0.844, 0.807, 0.846, 0.831, 0.854, 0.862,
        0.838, 0.791, 0.84, 0.796, 0.859, 0.814, 0.823, 0.864, 0.792, 0.828))

df %>% group_by(Technique) %>% summarise(n = n(), mean = mean(F1), sd = sd(F1))

ggplot(df, aes(x = Technique, y = F1, fill = Technique)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "F1 by Technique", x = "Technique", y = "F1")

fit <- aov(F1 ~ Technique, data = df)
summary(fit)                                   # F value and Pr(>F): p < 0.05 -> reject H0
TukeyHSD(fit)                                  # which pairs differ (if ANOVA is significant)
shapiro.test(residuals(fit))                   # normality of residuals
bartlett.test(F1 ~ Technique, data = df)       # equal variances


# ---------------------------------- TWO-WAY ANOVA -----------------------------

# ------------------------------------------------------------------------------
# Dataset 1: Machine Learning Algorithm Performance (Dataset1_ML_Accuracy.csv)
# H0A: no effect of Algorithm;  H0B: no effect of Dataset_Size;  H0AB: no interaction between Algorithm and Dataset_Size
# ------------------------------------------------------------------------------
# Task 1: Import the CSV file and inspect its structure
# (Example data written to "Dataset1_ML_Accuracy.csv" so the code runs; with the real file, skip write.csv)
write.csv(data.frame(
  Algorithm = c("Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm A", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm B", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C", "Algorithm C"),
  Dataset_Size = c("Small", "Small", "Small", "Small", "Small", "Large", "Large", "Large", "Large", "Large", "Small", "Small", "Small", "Small", "Small", "Large", "Large", "Large", "Large", "Large", "Small", "Small", "Small", "Small", "Small", "Large", "Large", "Large", "Large", "Large"),
  Accuracy = c(79.2, 80.0, 76.9, 76.7, 78.6, 85.6, 83.6, 81.3, 81.9, 83.0, 83.4, 82.0, 81.5, 81.7, 82.3, 87.0, 88.0, 88.4, 90.5, 88.0, 81.5, 78.5, 81.3, 80.3, 79.3, 91.0, 92.4, 90.6, 92.6, 93.3)), "Dataset1_ML_Accuracy.csv", row.names = FALSE)

df <- read.csv("Dataset1_ML_Accuracy.csv", stringsAsFactors = TRUE)
df$Algorithm <- factor(df$Algorithm, levels = c("Algorithm A", "Algorithm B", "Algorithm C"))
df$Dataset_Size <- factor(df$Dataset_Size, levels = c("Small", "Large"))
str(df)
summary(df)

# Task 2: Two-way ANOVA with interaction
fit2 <- aov(Accuracy ~ Algorithm * Dataset_Size, data = df)

# Task 3: F-statistic and p-value for each main effect and the interaction
summary(fit2)

# Task 4: Significant effects (p < 0.05 -> significant)
with(df, tapply(Accuracy, list(Algorithm, Dataset_Size), mean))      # cell means
interaction.plot(df$Algorithm, df$Dataset_Size, df$Accuracy, xlab = "Algorithm", ylab = "Mean Accuracy", trace.label = "Dataset_Size")

# Task 5: Conclusion -> read Pr(>F) for Algorithm, Dataset_Size and Algorithm:Dataset_Size:
#   p < 0.05 for a main effect = that factor affects Accuracy;
#   p < 0.05 for the interaction = the effect of Algorithm depends on Dataset_Size.


# ------------------------------------------------------------------------------
# Dataset 2: Employee Training Effectiveness (Dataset2_Training_Methods.csv)
# H0A: no effect of Training_Method;  H0B: no effect of Experience_Level;  H0AB: no interaction between Training_Method and Experience_Level
# ------------------------------------------------------------------------------
# Task 1: Import the CSV file and inspect its structure
# (Example data written to "Dataset2_Training_Methods.csv" so the code runs; with the real file, skip write.csv)
write.csv(data.frame(
  Training_Method = c("Online", "Online", "Online", "Online", "Online", "Online", "Online", "Online", "Online", "Online", "Classroom", "Classroom", "Classroom", "Classroom", "Classroom", "Classroom", "Classroom", "Classroom", "Classroom", "Classroom", "Hybrid", "Hybrid", "Hybrid", "Hybrid", "Hybrid", "Hybrid", "Hybrid", "Hybrid", "Hybrid", "Hybrid"),
  Experience_Level = c("Beginner", "Beginner", "Beginner", "Beginner", "Beginner", "Experienced", "Experienced", "Experienced", "Experienced", "Experienced", "Beginner", "Beginner", "Beginner", "Beginner", "Beginner", "Experienced", "Experienced", "Experienced", "Experienced", "Experienced", "Beginner", "Beginner", "Beginner", "Beginner", "Beginner", "Experienced", "Experienced", "Experienced", "Experienced", "Experienced"),
  Performance_Score = c(64, 61, 76, 64, 63, 74, 70, 69, 74, 70, 69, 65, 59, 60, 62, 68, 76, 75, 80, 72, 69, 72, 73, 66, 76, 77, 85, 79, 78, 75)), "Dataset2_Training_Methods.csv", row.names = FALSE)

df <- read.csv("Dataset2_Training_Methods.csv", stringsAsFactors = TRUE)
df$Training_Method <- factor(df$Training_Method, levels = c("Online", "Classroom", "Hybrid"))
df$Experience_Level <- factor(df$Experience_Level, levels = c("Beginner", "Experienced"))
str(df)
summary(df)

# Task 2: Two-way ANOVA with interaction
fit2 <- aov(Performance_Score ~ Training_Method * Experience_Level, data = df)

# Task 3: F-statistic and p-value for each main effect and the interaction
summary(fit2)

# Task 4: Significant effects (p < 0.05 -> significant)
with(df, tapply(Performance_Score, list(Training_Method, Experience_Level), mean))      # cell means
interaction.plot(df$Training_Method, df$Experience_Level, df$Performance_Score, xlab = "Training_Method", ylab = "Mean Performance_Score", trace.label = "Experience_Level")

# Task 5: Conclusion -> read Pr(>F) for Training_Method, Experience_Level and Training_Method:Experience_Level:
#   p < 0.05 for a main effect = that factor affects Performance_Score;
#   p < 0.05 for the interaction = the effect of Training_Method depends on Experience_Level.


# ------------------------------ SIMPLE & MULTIPLE REGRESSION ------------------
# (Example data with the described structure; replace with read.csv("your_file.csv") if given)
slr <- data.frame(
  Advertising_Spend = c(10.4, 10.6, 12.8, 13.4, 13.4, 14.1, 14.2, 14.4, 17.0, 21.8, 22.1, 22.4, 23.4, 26.1, 29.9, 30.5, 32.2, 32.7, 38.2, 39.9),
  Sales = c(78.9, 83.0, 74.8, 97.8, 87.6, 92.8, 82.5, 85.8, 108.7, 109.3, 111.0, 117.6, 126.8, 110.5, 147.3, 141.4, 150.7, 140.0, 165.5, 179.2))

mlr <- data.frame(
  Advertising_Spend = c(12.3, 16.4, 19.1, 37.0, 24.9, 31.6, 13.0, 25.3, 35.3, 25.7, 38.3, 36.5, 21.1, 10.0, 32.7, 13.8, 10.3, 31.9, 35.3, 35.1),
  Product_Price = c(195, 120, 108, 112, 198, 111, 116, 102, 105, 104, 135, 116, 131, 193, 117, 181, 174, 157, 158, 177),
  Store_Traffic = c(435, 292, 332, 298, 360, 595, 371, 228, 391, 525, 378, 481, 236, 225, 465, 219, 321, 354, 277, 215),
  Sales = c(80.4, 85.5, 96.3, 134.3, 81.1, 167.2, 90.6, 102.3, 148.4, 142.8, 152.8, 169.9, 87.5, 33.9, 155.8, 45.8, 47.8, 119.0, 123.0, 108.8))

# Q1. Build a regression model.
model_slr <- lm(Sales ~ Advertising_Spend, data = slr)
summary(model_slr)

# Q2. Write the regression equation.
coef(model_slr)        # Sales = b0 + b1 * Advertising_Spend

# Q3. Interpret the slope coefficient.
coef(model_slr)[2]     # increase in Sales for each 1-unit increase in Advertising_Spend

# Q4. Explain the meaning of R-squared.
summary(model_slr)$r.squared     # proportion of variation in Sales explained by Advertising_Spend

# Q5. Predict sales when advertising expenditure is 26.
predict(model_slr, newdata = data.frame(Advertising_Spend = 26))
predict(model_slr, newdata = data.frame(Advertising_Spend = 26), interval = "prediction")

plot(slr$Advertising_Spend, slr$Sales, pch = 19, xlab = "Advertising Spend", ylab = "Sales")
abline(model_slr, col = "red")

# Q6. Build an MLR model using all three independent variables.
model_mlr <- lm(Sales ~ Advertising_Spend + Product_Price + Store_Traffic, data = mlr)
summary(model_mlr)

# Q7. Interpret the coefficients.
coef(model_mlr)        # each = change in Sales per 1-unit change, keeping the other variables constant

# Q8. Compare R-squared and adjusted R-squared.
summary(model_mlr)$r.squared
summary(model_mlr)$adj.r.squared
