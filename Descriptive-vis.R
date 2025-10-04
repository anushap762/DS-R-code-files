#read.csv('path/airquality.csv',header = TRUE,sep=",")

airquality<-datasets::airquality

###Top/Bottom 10 rows
head(airquality,10) #top10 rows/obs
tail(airquality,10) #bottom 10 rows/obs

###Columns
airquality$Ozone
airquality[,c(1,2)] #include all rows with 1,2 columns
airquality[,-5] #exclude 5th col

###Summary
summary(airquality$Ozone)
summary(airquality)

###visualization
plot(airquality$Wind)
plot(airquality$Wind,airquality$Temp,type="p")

plot(airquality$Wind,xlab = "ozone concentration",ylab="no of instances"
     ,main = "Ozone levels in NY city", col="blue")

###Horizontal Bar plot
barplot(airquality$Wind,xlab = "ozone concentration",ylab="no of instances"
     ,main = "Ozone levels in NY city", col="blue",horiz=F,axes = T)
###Histogram
hist(airquality$Temp)
hist(airquality$Temp,xlab='solar rad.',main='Solar radiation values in air',col='blue')

### Single Box plot
boxplot(airquality$Wind,main='Box plot')
boxplot(airquality$Wind)$out

#multiple box plots
boxplot(airquality[,0:4],main='multiple box plots')

#mfrow-no.of rows & columns
#mar-margin of the grid--c(left,bottom,right,up)
#bty-whether a border is included
#and position of the labels(las:1 for horizontal, las-0 for vertical)
#bty-box around the plot
par(mfrow=c(3,3),mar=c(2,5,2,1),las=0,bty="o")
plot(airquality$Wind)
plot(airquality$Wind,airquality$Temp)
plot(airquality$Wind,type="l")
plot(airquality$Wind,type="b")
plot(airquality$Wind,type="p")
barplot(airquality$Wind,xlab = "ozone concentration",ylab="no of instances"
        ,main = "Ozone levels in NY city", col="blue",horiz=F,axes = T)
hist(airquality$Temp,xlab='solar rad.',main='Solar radiation values in air',col='blue')
boxplot(airquality$Wind,main='Box plot')
hist(airquality$Temp)
boxplot(airquality[,0:4],main='multiple box plots')
