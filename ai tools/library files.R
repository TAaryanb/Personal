
# install.packages(c("dplyr", "ggplot2", "tibble"))
library(dplyr)
library(ggplot2)

# =============================================================================
# PART 1: SHORT NOTES (theory with examples)
# =============================================================================

# ---- 1. Data frame and tibble -----------------------------------------------
# A data frame is a table: each column is a variable, each row an observation.
# Columns can have different types but must have the same length.
# A tibble is the tidyverse version of a data frame. It prints only the first
# 10 rows, shows column types, never changes strings to factors and does not
# partially match column names.
ex_df <- data.frame(Name = c("Asha", "Ravi"), Marks = c(82, 75))
ex_tb <- tibble(Name = c("Asha", "Ravi"), Marks = c(82, 75))
ex_df
ex_tb

# ---- 2. Vector vs matrix ----------------------------------------------------
# A vector has one dimension. A matrix has two (rows and columns).
# Both can hold only one data type.
ex_v <- c(1, 2, 3, 4, 5, 6)
ex_m <- matrix(ex_v, nrow = 2)   # filled column by column
ex_v[2]       # second element: 2
ex_m[2, 3]    # row 2, column 3: 6

# ---- 3. IQR method for outliers ---------------------------------------------
# IQR = Q3 - Q1 is the spread of the middle 50% of the data.
# Lower limit = Q1 - 1.5*IQR, upper limit = Q3 + 1.5*IQR.
# Values outside the limits are possible outliers. Check them before removing.
ex_x <- c(10, 12, 13, 14, 15, 16, 60)
ex_q <- quantile(ex_x, c(0.25, 0.75))                    # 12.5, 15.5
ex_lim <- ex_q + c(-1.5, 1.5) * IQR(ex_x)                # 8, 20
ex_x[ex_x < ex_lim[1] | ex_x > ex_lim[2]]                # 60

# ---- 4. Operators -----------------------------------------------------------
# Arithmetic: + - * / ^ %% (remainder) %/% (integer division)
17 %% 5       # 2
17 %/% 5      # 3
# Comparison: > < >= <= == !=
5 != 3        # TRUE
# Logical: & | ! work element by element; && || are for single values
c(TRUE, TRUE) & c(TRUE, FALSE)    # TRUE FALSE
# Assignment: <- = ->
# Others: : (sequence), %in% (membership), %*% (matrix product), $ (column)
3 %in% 1:5    # TRUE

# ---- 5. str() and summary() -------------------------------------------------
# str() shows the structure: object type, size, column types and first values.
# summary() gives min, quartiles, median, mean and max for numbers, counts for
# factors, and the number of missing values (NA) if there are any.
str(iris)
summary(iris)

# ---- 6. Factor and character vector -----------------------------------------
# A character vector stores text. A factor stores categories with a fixed set
# of levels, used in grouping, plotting and models. Levels can be ordered.
ex_chr <- c("Low", "High", "Medium", "Low")
ex_fac <- factor(ex_chr, levels = c("Low", "Medium", "High"))
levels(ex_fac)       # "Low" "Medium" "High"
table(ex_fac)        # Low 2, Medium 1, High 1
as.integer(ex_fac)   # 1 3 2 1

# ---- 7. head(), tail(), View() ----------------------------------------------
# head() shows the first 6 rows, tail() the last 6. View() opens a spreadsheet
# viewer. R is case-sensitive: use tail(), not Tail().
head(mtcars)
tail(mtcars, 3)      # last 3 rows
if (interactive()) View(mtcars)

# ---- 8. Standardization and normalization -----------------------------------
# Both put variables on comparable scales.
# Standardization: z = (x - mean)/sd, giving mean 0 and sd 1.
# Normalization (min-max): (x - min)/(max - min), giving values from 0 to 1.
# Min-max scaling is strongly affected by outliers.
ex_s <- c(10, 20, 30, 40, 50)
as.numeric(scale(ex_s))                   # -1.26 -0.63 0 0.63 1.26
(ex_s - min(ex_s)) / (max(ex_s) - min(ex_s))   # 0 0.25 0.5 0.75 1

# ---- 9. Correlation and covariance ------------------------------------------
# Covariance shows whether two variables move together (+) or in opposite
# directions (-). Its size depends on the units.
# Correlation is covariance divided by both standard deviations. It is unit-free
# and lies between -1 and 1. It measures linear association, not cause.
ex_hours <- c(1, 2, 3, 4, 5)
ex_marks <- c(40, 50, 55, 70, 80)
cov(ex_hours, ex_marks)   # 25
cor(ex_hours, ex_marks)   # 0.99

# ---- 10. ggplot2 components --------------------------------------------------
# Data, aesthetics (mapping), geoms (shapes), statistics, scales, coordinates,
# facets and themes. Layers are added with +.
ggplot(data = mtcars, aes(x = wt, y = mpg)) +   # data and aesthetics
  geom_point() +                                # geom
  facet_wrap(~ am) +                            # facets
  labs(title = "Weight vs mileage") +           # labels
  theme_minimal()                               # theme

# ---- 11. Chi-square test ----------------------------------------------------
# Compares observed counts (O) with expected counts (E):
#   chi-square = sum((O - E)^2 / E)
# Goodness of fit: does one categorical variable follow given proportions?
# Independence: are two categorical variables associated?
# Use counts, not percentages. Expected counts should usually be at least 5.
chisq.test(c(60, 40), p = c(0.5, 0.5))   # X-squared = 4, p = 0.0455

# ---- 12. arrange() and filter() ---------------------------------------------
# arrange() changes the order of rows. filter() chooses rows by a condition.
mtcars %>% arrange(cyl, desc(mpg))     # by cyl, then highest mpg first
mtcars %>% filter(mpg > 20, cyl == 4)  # both conditions must be true

# ---- 13. group_by() and summarize() -----------------------------------------
# group_by() splits the data into groups. summarize() then returns summary
# values for each group. n() counts the rows in a group.
mtcars %>% group_by(gear) %>% summarize(cars = n(), avg_mpg = mean(mpg))

# ---- 14. aes() in ggplot2 ---------------------------------------------------
# aes() maps variables to x, y, colour, fill, size or shape. A fixed value goes
# outside aes().
ggplot(mtcars, aes(wt, mpg, colour = factor(cyl))) + geom_point()   # mapped
ggplot(mtcars, aes(wt, mpg)) + geom_point(colour = "blue")          # fixed

# ---- 15. labs() -------------------------------------------------------------
# Sets the title, subtitle, axis labels, legend titles and caption.
ggplot(mtcars, aes(wt, mpg)) + geom_point() +
  labs(title = "Mileage by weight", x = "Weight (1000 lb)",
       y = "Miles per gallon", caption = "Source: mtcars")

# ---- 16. facet_wrap() and geom_smooth() -------------------------------------
# facet_wrap() draws one panel for each category.
ggplot(mtcars, aes(wt, mpg)) + geom_point() + facet_wrap(~ cyl)
# geom_smooth() adds a trend line with a confidence band. method = "lm" gives a
# straight line; se = FALSE hides the band.
ggplot(mtcars, aes(wt, mpg)) + geom_point() +
  geom_smooth(method = "lm", se = FALSE)


# =============================================================================
# PART 2: DPLYR
# =============================================================================

# ---- dplyr: mtcars -----------------------------------------------------------
data(mtcars)
mtcars %>% filter(mpg > 20)
mtcars %>% arrange(hp)
mtcars %>% arrange(desc(hp))
mtcars %>% distinct(cyl)
mtcars %>% rename(Miles_Per_Gallon = mpg, Horsepower = hp, Weight = wt)
mtcars %>% summarize(avg_mpg = mean(mpg), max_hp = max(hp), min_wt = min(wt))
mtcars %>% group_by(cyl) %>% summarize(avg_mpg = mean(mpg))

# ---- dplyr: airquality -------------------------------------------------------
data(airquality)
airquality %>% filter(Temp > 80)
airquality %>% arrange(Wind)
airquality %>% arrange(desc(Wind))
airquality %>% distinct(Month)
airquality %>% rename(Ozone_Level = Ozone, Solar_Radiation = Solar.R,
                      Temperature = Temp)
airquality %>% summarize(avg_temp = mean(Temp, na.rm = TRUE),
                         max_wind = max(Wind, na.rm = TRUE),
                         min_solar = min(Solar.R, na.rm = TRUE))
airquality %>% group_by(Month) %>% summarize(avg_temp = mean(Temp, na.rm = TRUE))

# ---- dplyr: PlantGrowth ------------------------------------------------------
data(PlantGrowth)
PlantGrowth %>% filter(weight > 5.0)
PlantGrowth %>% arrange(weight)
PlantGrowth %>% arrange(desc(weight))
PlantGrowth %>% distinct(group)
PlantGrowth %>% rename(Plant_Weight = weight, Treatment_Group = group)
PlantGrowth %>% summarize(avg = mean(weight), max = max(weight),
                          min = min(weight))
PlantGrowth %>% group_by(group) %>% summarize(avg = mean(weight))



# =============================================================================
# PART 3: CHAPTER 3 PLOTS
# =============================================================================

# ---- Chapter 3, 1: mtcars plots ----------------------------------------------
ggplot(mtcars, aes(mpg)) + geom_histogram(bins = 10) +
  labs(title = "Mileage distribution")
ggplot(mtcars, aes(factor(cyl), mpg)) + geom_boxplot() + labs(x = "Cylinders")
ggplot(mtcars, aes(factor(cyl))) + geom_bar() +
  labs(x = "Cylinders", y = "Cars")
ggplot(mtcars, aes(hp, mpg)) + geom_point() + geom_smooth(method = "lm")
# Observations:
# 1. Mileage ranges from 10.4 to 33.9 mpg, with many cars between 15 and 22.
# 2. The distribution is slightly right-skewed.
# 3. Mean mpg falls as cylinders rise: about 26.7 (4), 19.7 (6), 15.1 (8).
# 4. 8-cylinder cars are most common (14), then 4 (11) and 6 (7).
# 5. Horsepower and mileage are strongly negatively related (r = -0.78 approx.).

# ---- Chapter 3, 2: students --------------------------------------------------
students <- data.frame(
  Student = c("A","B","C","D","E","F","G","H"),
  Department = c("CS","IT","CS","ENTC","IT","CS","ENTC","IT"),
  Maths = c(85,72,90,65,78,95,60,82),
  Physics = c(80,68,88,70,75,92,62,85),
  Programming = c(95,80,92,72,85,98,65,90))
ggplot(students, aes(Maths)) + geom_histogram(binwidth = 5)
ggplot(students, aes(Department, Maths)) + geom_boxplot()
ggplot(students, aes(Department)) + geom_bar()
ggplot(students, aes(Maths, Programming)) + geom_point() +
  geom_smooth(method = "lm")
# 1. Maths marks range from 60 to 95.
# 2. CS has the highest average (90), then IT (77.3) and ENTC (62.5).
# 3. CS and IT have 3 students each; ENTC has 2.
# 4. Maths and Programming have a strong positive relationship.
# 5. Student F scores highest in all three subjects.

# ---- Chapter 3, 3: retail sales ----------------------------------------------
sales <- data.frame(
  Month = rep(c("Jan","Feb","Mar","Apr","May","Jun"), 2),
  Category = rep(c("Electronics","Clothing"), each = 6),
  Sales = c(45000,52000,48000,60000,65000,70000,
            30000,35000,32000,40000,42000,50000),
  Units = c(45,52,48,60,65,70, 60,70,64,80,84,100))
sales$Month <- factor(sales$Month, levels = month.abb[1:6])
ggplot(sales, aes(Month, Sales, colour = Category, group = Category)) +
  geom_line() + geom_point()
totals <- sales %>% group_by(Category) %>% summarize(Total = sum(Sales))
ggplot(totals, aes(Category, Total)) + geom_col()
ggplot(sales, aes(Sales)) + geom_histogram(binwidth = 5000)
ggplot(sales, aes(Units, Sales, colour = Category)) + geom_point()
# 1. Electronics total 340,000 against 229,000 for Clothing.
# 2. Both categories dip in March, then rise to a June peak.
# 3. From January to June, Electronics grew 55.6% and Clothing 66.7%.
# 4. Clothing sells more units (458 vs 340) but earns less.
# 5. Sales rise with units: 1,000 per unit for Electronics, 500 for Clothing.

# ---- Chapter 3, 4: patients --------------------------------------------------
patients <- data.frame(
  Age = c(22,25,30,35,40,45,50,55,60,65),
  Gender = rep(c("Male","Female"), 5),
  BP = c(110,115,118,125,130,135,140,145,150,155),
  Cholesterol = c(160,170,175,180,190,195,210,220,230,245))
ggplot(patients, aes(Age)) + geom_histogram(binwidth = 10)
ggplot(patients, aes(Gender, BP)) + geom_boxplot()
ggplot(patients, aes(Age, BP)) + geom_point() +
  geom_smooth(method = "lm")
ggplot(patients, aes(BP, Cholesterol)) + geom_point() +
  geom_smooth(method = "lm")
# 1. Ages are spread fairly evenly from 22 to 65.
# 2. Female mean BP (135) is slightly above male (129.6), with much overlap.
# 3. BP rises almost linearly with age.
# 4. Cholesterol rises with BP.
# 5. These are associations in 10 patients and do not show cause.



# =============================================================================
# PART 4: CHOOSING A GRAPH
# =============================================================================

# ---- Choosing a graph --------------------------------------------------------
# 1. Spend vs items bought: scatterplot. Upward or downward pattern gives
#    direction; tightness gives strength.
# 2. Salary by department: boxplot. Median, spread and outliers per department.
# 3. Quarterly revenue, 5 years: line graph. Long-term trend, repeating quarterly
#    pattern, sudden changes.
# 4. Unusual claim amounts: boxplot. Points beyond the 1.5*IQR whiskers are
#    outliers.
# 5. Experience vs salary: scatterplot. Direction, strength, linearity and
#    unusual cases.
# 6. Marks in four sections: boxplot. Compares medians, variability, outliers.
# 7. Monthly patients, 2 years: line graph. Trend, seasonal peaks and dips.
# 8. Loan amounts: histogram with boxplot. Histogram shows shape and skew;
#    boxplot flags high values.





# =============================================================================
# PART 5: CHAPTER 4, STATISTICS AND TESTS
# =============================================================================

# ---- Chapter 4: statistics ---------------------------------------------------
# Q1. Complaints
x <- c(4,6,5,8,6,7,5,9,6,4,7,11)
mean(x)     # 6.5
median(x)   # 6
tab <- table(x)
as.numeric(names(tab)[tab == max(tab)])   # mode = 6

# Q2. Marks
m <- c(42,55,61,48,75,68,55,82,90,73)
sort(m)
quantile(m, c(0.25, 0.5, 0.75))   # 55, 64.5, 74.5
rank(m)[m == 82]                  # 9 (rank 1 = lowest)
quantile(m, 0.75)                 # 74.5
# About 75% of students scored 74.5 or less.

# Q3. Skewness
A <- c(10,12,13,14,15,16,18)
B <- c(5,7,8,9,10,11,35)
mean(A); median(A)   # 14, 14
mean(B); median(B)   # 12.14, 9
# B is positively skewed: its mean exceeds its median because 35 pulls it up.

# Q4. Advertising and sales
d <- data.frame(X = c(2,4,5,7,8), Y = c(10,13,15,18,20))
cov(d$X, d$Y)   # 9.45
cor(d$X, d$Y)   # 0.999
# The relationship is positive and very strong: weeks with higher advertising
# spend have higher sales. Five observations and correlation alone do not prove
# causation.

# ---- Hypothesis tests --------------------------------------------------------
# Q5. One-sample t-test. H0: mu = 10. H1: mu != 10.
# Used because there is one small sample and the population sd is unknown
# (assumes approximate normality).
x <- c(9.5,10.2,9.8,10.5,9.7,10.1,9.6,10.0)
t.test(x, mu = 10)
# t = -0.629, df = 7, p = 0.549. p > 0.05, so do not reject H0: no significant
# difference from 10 hours.

# Q6. Independent t-test. H0: muA = muB. H1: muA != muB.
# Two independent groups with small samples; Welch's version does not assume
# equal variances.
A <- c(72,75,78,74,71,77)
B <- c(80,82,79,85,81,83)
t.test(A, B)
# t = -5.03, df = 9.49, p = 0.0006. Reject H0: Method B's mean (81.67) is
# significantly higher than A's (74.5). With var.equal = TRUE, df = 10.

# Q7. Paired t-test. The same employees are measured twice.
# With d = After - Before, H0: mu_d = 0 and H1: mu_d != 0.
before <- c(60,62,58,65,63,61)
after  <- c(65,66,62,70,67,64)
t.test(after, before, paired = TRUE)
# t = 13.56, df = 5, p = 0.00004. Reject H0: productivity changed, rising by
# about 4.17 points on average.

# Q8. One-proportion z-test. H0: p = 0.60. H1: p > 0.60.
r <- prop.test(132, 200, p = 0.6, alternative = "greater", correct = FALSE)
sqrt(unname(r$statistic))   # z = 1.732
r$p.value                   # 0.0416
# p < 0.05, so reject H0: satisfaction is significantly above 60%.

# Q9. Two-proportion z-test. H0: pA = pB. H1: pA != pB.
# Used to compare two independent proportions with large samples.
r <- prop.test(c(120,150), c(300,320), correct = FALSE)
r
sqrt(unname(r$statistic))   # |z| = 1.725
# z = -1.725 (A - B), p = 0.0845. p > 0.05, so do not reject H0: 40% and 46.9%
# do not differ significantly.

# Q10. Chi-square test of independence.
# H0: learning mode and year are independent. H1: they are associated.
# Both variables are categorical counts.
tab <- matrix(c(35,25, 28,32, 22,38), nrow = 3, byrow = TRUE,
              dimnames = list(c("First","Second","Third"),
                              c("Online","Classroom")))
r <- chisq.test(tab)
r$expected   # 28.33 Online, 31.67 Classroom in every row
r
# Chi-square = 5.662, df = 2, p = 0.059. Do not reject H0: no significant
# association at 5%, although p is close to 0.05.

# Q11. Goodness-of-fit test.
# H0: each beverage has proportion 0.25. H1: at least one differs.
# Used for one categorical variable against expected proportions.
chisq.test(c(36,24,30,30), p = rep(0.25, 4))
# Chi-square = 2.4, df = 3, p = 0.494. Do not reject H0: no evidence that
# preferences are unequal.




# =============================================================================
# PART 6: CHAPTER 5, ANOVA
# =============================================================================

# ---- Chapter 5: ANOVA --------------------------------------------------------
# One-way (Datasets 1-3). Replace the file and column names with yours.
# For the other datasets use Performance_Score ~ Training_Method and
# F1_Score ~ Augmentation. If p < 0.05, reject H0: at least one group mean
# differs. Otherwise there is no significant difference.
if (file.exists("file.csv")) {
  df <- read.csv("file.csv", stringsAsFactors = TRUE)
  fit <- aov(Accuracy ~ Algorithm, data = df)
  print(summary(fit))
  print(TukeyHSD(fit))   # which pairs differ
}

# Two-way. Report the F value and Pr(>F) for each of the three effect rows.
# An effect is significant if p < 0.05. Read the interaction first: if it is
# significant, the effect of one factor depends on the level of the other.
if (file.exists("Dataset1_ML_Accuracy.csv")) {
  df <- read.csv("Dataset1_ML_Accuracy.csv", stringsAsFactors = TRUE)
  str(df)
  print(summary(df))
  fit <- aov(Accuracy ~ Algorithm * Dataset_Size, data = df)
  print(summary(fit))
}
if (file.exists("Dataset2_Training_Methods.csv")) {
  df2 <- read.csv("Dataset2_Training_Methods.csv", stringsAsFactors = TRUE)
  str(df2)
  print(summary(df2))
  fit2 <- aov(Performance_Score ~ Training_Method * Experience_Level, data = df2)
  print(summary(fit2))
}

# =============================================================================
# PART 7: REGRESSION
# =============================================================================

# ---- Regression --------------------------------------------------------------
# Replace slr.csv and mlr.csv with your files.
if (file.exists("slr.csv")) {
  slr <- read.csv("slr.csv")
  m1 <- lm(Sales ~ Advertising_Spend, data = slr)
  print(summary(m1))
  print(coef(m1))
  print(predict(m1, data.frame(Advertising_Spend = 26)))
}
if (file.exists("mlr.csv")) {
  mlr <- read.csv("mlr.csv")
  m2 <- lm(Sales ~ Advertising_Spend + Product_Price + Store_Traffic, data = mlr)
  print(summary(m2))
}
# * Equations: Sales = b0 + b1*Advertising. For MLR:
#   Sales = b0 + b1*Advertising + b2*Price + b3*Traffic.
# * Slope: b1 is the expected change in sales for a one-unit rise in advertising.
# * MLR coefficients: each is the expected change in sales for a one-unit rise in
#   that variable, holding the other two constant. The sign gives the direction.
# * R-squared: the share of variation in sales explained by the model.
# * Adjusted R-squared: R-squared penalised for extra predictors. It rises only
#   if a new predictor improves the model more than expected by chance, so use
#   it to compare SLR with MLR.
