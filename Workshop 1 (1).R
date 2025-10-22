
# Mathematical operators
## Session 01

### Addition #Commenting out
1+2

## Subtraction
9-6

##Multiplication
5*4

##Division
10/2

##Exponentiation
5**2
5^2

##Modulo: Returns the remainder after division
4%%2
5%%2
8%%3

(3*5)+6
3*5+6
#BODMAS

#Assignment of variables <-

x=3
x<-23  #23 is the age of the respondent
y<-3
z<-x+y
z
x+y

##Print the variable x
x
y
z

print(x) ##Prints the variable x

##Adding assigned variables
y<- 18

x+y

z<-x+y

z

##Types of variables

##Numeric/float : 4.567896
##Integer 4
##Logical: Boolean: TRUE. FALSE
##Characters: Text or strings: NSU43

c<- 5.897896
c<-'abc'
d<-"It's my birthday'" #use double quotation
class(c)
class(d)

##Check class of variables
X<- FALSE
class(X)
x<-TRUE

z<-3
class(z)

a<-"456"
class(a)

b<-TRUE
class(b)


##########

##Convert class of variable
x<-5.67

x1<-as.integer(x)

y<-8
y<-as.integer(y)
class(y)
x1<-as.numeric(x1)
x

a<-43
a<-as.character(a)
class(a)

a<-'abc43' #String
a<-as.numeric(a)

a<-TRUE
class(a)
a<-as.numeric(a)
a

a<-as.character(a)
class(a)


x<-4.5678
class(x)
x<-as.integer(x)

x<-as.numeric(x)
x


#Create a vector

##Numeric vector
x<-5.6 
class(x)

y<-c(3,4,6,7,8)
y
class(y)


z<-c(3.4, 7.8, 6.7, 7, 9)
z
class(z)

name<-c("Tom","Harry", "Swan")
class(name)
name

z[2:4] #consecutive
z[c(1,3,5)] #Square brackets are always used for slicing

plot(y)
plot(z[1:3])

d <- 1:100 #Sequence
class(d)

n<-c(1:500) #Sequential vector
class(n)


n<- c(2,3,7,8,9)
n1<-c(6,7,4,5,0)
n+n1
n+2
n-n1
n/n1
n*n1
n^n1
n%%n1
m<-n+n1
m

 

##Character vector
c<-c("d", 'g', 'k')

c<-c('d,g,k')
c

d<-c('d', 'p', 'w', 'l')

s<-c(d,c)
s

##Boolean vector
b<-c(TRUE, FALSE, TRUE)
b
d<-c(4, 5, 6)
z<-c(d,b)
z
d+b

c(c,d)

##Assign names to vectors

m<-c(4,7,9,2,1)
names(m)<-c("Sun", "Mon", "Tue", "Wed", 'Thu')
m

days<-c("Sun", "Mon", "Tue", "Wed", "Fri")
#d<-c(7,8,9,4,5)
names(m)<-days
m
days


##Check first few entries
library(dplyr)
mtcars
data<-mtcars
data
class(data)
View(data)

head(mtcars,5)
tail(mtcars,4)
head(mtcars)
tail(mtcars)

View(mtcars) #open a different window

read.csv("Beacon.csv") #File must be in working directory for this format

data<-read.csv("C:/Users/zahir/Documents/R Workshops for NSU/Beacon.csv")
data
#C:/Users/zahir/Documents/R Workshops for NSU

#File can be in any directory
class(data)

head(data, 12)
tail(data, 10)

##Using SUM with vectors
n<- c(2,3,7,8,9)
n1<-c(6,7,4,5,0)
n+n1
total<-sum(n)+sum(n1)
total

sum(n1)

n<-c(4,5,6,9,8)
total<-sum(n)+sum(n1)
total

##Selection within vectors, use []
##Use c when selecting more than 1
###Slicing
n1
n1[4:5] #sequential

n1[c(2,4:5)] #non sequential

n1[3:5]

m
m[c("Mon", "Wed")]
data['Open']


#Calculate basic descriptive statistics

View(data)
summary(data)
#hist(data$Close)
#Vector
mean(m)
median(m)
var(m)
sd(m)
min(m)
max(m)

#Dataframe
data<-read.csv('Beacon.csv')
data$Close
mean(data$Close)
median(data$Close)
var(data$Close)
sd(data$Close)
min(data$Close)
max(data$Close)

mean(data$Volume)

data$Open

write.csv(data, "test.csv", row.names=FALSE)

#Comparison operators
##The (logical) comparison operators known to R are:
##< for less than
##> for greater than
##<= for less than or equal to
##>= for greater than or equal to
##== for equal to each other
##!= not equal to each other

x<-9
x>=2

z<-c(3,5,7,8,9)
y<-c(8,7,5,3,2)
z>=y

z<-3.4
class(z)

c<-'nsu'
class(c)
c>=z #results do not always make sense

##Comparing numeric to character returns FALSE
##If the two arguments are atomic vectors of different types, one is coerced to the type of the other, the (decreasing) order of precedence being character, complex, numeric, integer, logical and raw.

n1>n
##Each item is compared according to position

#n<-c[1:6]
#n1>n

##Test using logical operator
o<-n+n1
o
o<-o>2
o

#Matrices
##Byrow determines if the data will be filled by rows or columns
1:6
matrix(1:6, byrow=FALSE, ncol=3)#default setting
matrix(1:6, byrow=TRUE, ncol=3)
matrix(1:6, ncol=3)
matrix(1:6, nrow=3)

matrix(1:8, ncol=4)

##Combining vectors to form a matrix
a<-c(1,2)
b<-c(3,4)
c<-c(5,6)

d<-c(a,b,c)
d


mat<-matrix(d, byrow=TRUE, nrow=3)
print(mat)

mat<-matrix(c(a,b,c), byrow=FALSE, nrow=3)
mat

##Naming a matrix
mat
colnames(mat)<-c("US", "Non US")
rownames(mat)<-c('x', 'y', 'z')
mat

##Calculate row and column totaland mean in matrix
row<-rowSums(mat)
row
col<-colSums(mat)
col
rmean<-rowMeans(mat)
rmean
cmean<-colMeans(mat)
cmean

##Column bind and row bind functions
mat
mat<-cbind(mat,row)
mat<-rbind(mat,col)
mat

mat 
mat1<-matrix(9:14, byrow=FALSE, nrow=3)
mat1
mat2<-rbind(mat, mat1)
mat2
rownames(mat2)<-c('a', 'b', 'c', 'd', 'e', 'f')
mat2


##Basic charts in R
m<-c(4,7,9,2,1)
names(m)<-c("Sun", "Mon", "Tue", "Wed", 'Thu')
m

plot(m)

plot(m, 
     xlab='Numbers', #x axis label
     ylab="Frequency", #y axis label
     main="Test Chart" #name of chart
)

##This will create a basic plot

barplot(m, 
        xlab="No", 
        ylab="Frequency", 
        main="Chart No 2"
)

##This creates a barchart

##Plot function arguments
##"p" - points
##"l" - lines
##"b" - both points and lines
##"c" - empty points joined by lines
##"o" - overplotted points and lines
##"s" and "S" - stair steps
##"h" - histogram-like vertical lines
##"n" - does not produce any points or lines
a<- seq(1, 10, 1)
a
x <- seq(-pi,pi,0.1)
y<- seq(-10, 10, 1)
x
y
plot(x, sin(x),
     main="The Sin Function",
     xlab='Value of x',
     ylab="sin(x)",
     type="h",
     col="#201E90")
##List of colors in R: http://www.stat.columbia.edu/~tzheng/files/Rcolor.pdf

