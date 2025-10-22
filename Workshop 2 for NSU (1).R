#Workshop for NSU Session 2

#Getting help in R

help(barplot)

##Stack overflow https://stackoverflow.com/questions/tagged/r

#Concept of working directory

getwd()
setwd("C:/Users/zahir/Documents/R Workshops for NSU")

#C:\Users\zahir\Documents\R Workshops for NSU
#C:\Users\zahir\Documents\NSU courses

#Creating a data frame
name<-c("Mary", "Ann", "Tom")
age<-c(14,17,17)
salary<-c(10000, 13000, 11000)
x<-data.frame(name,age, salary)

print(x)
View(x)#displays the data frame in a separate window
class(x)
str(x)

x$age
x$salary
plot(x$age, x$salary)

#difference between $ and slicing
x
x[1:2,1:2]
x[1:3,c(1,3)]

View(mtcars)

data<-mtcars
class(data)
str(data)
data$mpg
data

median(data$disp)
summary(data)

##Change the header
names(x)<-c("Person", "Age", "Salary")
x
names(x)[3] <- "Salaries"
x

#Conditional Statements

##If else 
age<-28

if(age<=18){
   print("Minor")
} else {
   print("Not minor")
}

if(age<=18){
   print("Minor")
} else if(age>18 & age<65){
   print("Working population")
} else {
   print("Retired")
}

ifelse(x$Age>16, "Adult", "Minor")
##Ifelse when together does not need a loop

#While loop

a<-2 #initialize
while (a<=3){
  print(a)
  a=a+1
}

a
##Loop breaks when a=4

#Importing documents in R

##Text documents
txt<-readLines("workshop 2.txt")
txt
View(txt)

##Using the import dataset button to import text, csv and xls files

##View the file
#View(workshop_2)

##Use CTRL+L to clear screen

##Using read.csv
data<-read.csv("workshop 2.csv")
View(data)
str(data)
data$education
names(data)

##First and last records
head(data,10) #data.head()
tail(data, 50)
dim(data) #dimensions of the dataframe

data2<-data[c(1:5, 7:9),c(1:4,7)]
data2
data[,5:9]

data$marital
data$marital!="single"



##Using subset
marloan<-subset(data, marital=="married" & loan=="yes") ##married and loan
marloan<-subset(data, marital=="married" | loan=="yes") ##married or loan
marloan

#Summaries and Tables
summary(data$duration)
mean(data$age)
sd(data$age)
median(data$age)

#Summarize categorical data
summary(data$marital)
x<-table(data$marital)
x
table(data$education, data$poutcome)

#Plotting
table(data$marital)
barplot(table(data$marital), 
        xlab="Marital Status", 
        ylab="Number", 
        main="Respondents by marital status", 
        col="#7F8C8D")

barplot(table(data$marital), 
        xlab="Marital Status", 
        ylab="Number", 
        main="Respondents by marital status", 
        col="Red", 
        horiz=T)

mosaicplot(table(data$housing,data$marital), 
           col="Blue",
           main='Mosiac Plot')

table(data$housing,data$marital)

##More visualization

#names(data)[names(data)=="Age"]<-"age"
head(data)
str(data)

boxplot(data$age, col="Blue")
summary(data$age)

##Compare age to education

boxplot(data$age~data$education)

##Histograms
hist(data$age)
hist(data$age, 
     breaks=80,  col='Blue')
#hist(data$age, bins=20, col='Blue')

##Scatterplots (plot(x,y))

par(mfrow=c(1,2))#plot multiple charts

plot(data$duration,data$age)
plot(data$age,data$duration)
hist(data$age, breaks=100, col='Blue')

par(mfrow=c(1,1))
plot(data$duration,data$age)



#Data visualization using ggplot2

library("ggplot2")

#scatterplot: quantitative variables

data1<-read.csv("workshop 2.csv")

#names(data)[names(data)=="?..age"]<-"age"

ggplot(data=data1)+
  geom_point(mapping=aes(x=age,y=duration, alpha=age), col="Blue")

ggplot(data=data1)+
  geom_point(mapping=aes(x=age,y=duration, shape=marital), col="Blue")

ggplot(data=data)+
   geom_point(aes(x=age,y=duration, col=marital))

#scatterplot for categorical?
ggplot(data=data)+
  geom_point(mapping=aes(x=age,y=education), col="Blue")

#Facets
ggplot(data=data)+
  geom_point(mapping=aes(x=age,y=marital, alpha=age), col="Blue")+
  facet_wrap(~education, ncol=2)

#Barchart
ggplot(data=data)+
  geom_bar(aes(x=age, col=marital))

ggplot(data=data)+
  geom_bar(mapping=aes(x=age, fill=marital))

ggplot(data=data)+
  geom_bar(mapping=aes(x=age), fill="Blue")

ggplot(data=data)+
   geom_bar(mapping=aes(x=age), col="Blue")

#Boxplots

p<-ggplot(data=data, aes(education, age))
p

p+
   geom_boxplot()

p+geom_boxplot() + coord_flip()

p+geom_boxplot(notch=TRUE, col ="Red")

p + geom_boxplot(varwidth = TRUE)

p + geom_boxplot(fill = "blue", colour = "Magenta")

p + geom_boxplot(outlier.colour = "red", outlier.shape = 2)

p + 
  geom_boxplot(outlier.shape = NA) + 
  geom_jitter(width = 0.2, alpha=0.09)

p + geom_boxplot(aes(col= housing))

###https://ggplot2.tidyverse.org/reference/geom_boxplot.html

##Histograms

q<-ggplot(data=data, aes(age))

q+
  geom_histogram()+
  geom_freqpoly()

##maps using map_data

nz<-map_data("france")
nz
ggplot(nz, aes(long, lat, group=group))+
  geom_polygon(col="Blue", fill="Grey")





