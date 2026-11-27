# CA = turnover / Revenue
#EMP = Number of employees
data <- data.frame(
  company_ID = c(1:5),
  company_name = c("ASSO", "XYZ", "COOP", "metal", "SOTEX"),
  CA = c(1800.235, 20000, 5126.230, 6251.123, 1500),
  EMP = c(800, 450, 25, 75, 60),
  creation_date = as.Date(c("2012-01-01", "2013-09-23", "2014-11-15", "2014-05-11", "2015-03-27")),
  secteur_act = c("services", "services", "agricole", "industrie", "industrie"),
  stringsAsFactors = TRUE)
data

# to add new variable called status 
data$status <- c(
  rep("public",2),
  rep("private",2),
  "public")
data

#to check the first line
head(data,1)

#to check last line
tail(data,1)

#to check a specific colum in the data frame
check_colum<- data.frame(data$CA)
check_colum

#to get a summary as well as the structure 
summary(data)
str(data)

#to add new lines(using rbind)
data_added <- data.frame(
  company_ID=c(6:7),
  company_name=c("company6","comapany7"),
  CA=c(100,NA),
  EMP=c(NA,8),
  creation_date=as.Date(c("2018-01-11","2020-09-12")),
  secteur_act=c("agricole","industrie"),
  status=c("prive","public"),
  stringsAsFactors= TRUE)
data_2 <- rbind(data , data_added)
data_2

#to eliminate the the missing values
na.omit(data_2)

#we want the values to be assigned to the names of the company 
# donne[, -2]keep all rows and drop colum 2(nom_entre) 
#the row names with numeric values will be changed with the names of the companies
data <- data.frame(data[, -2],row.names=data$company_name)
data


#extracting data based on criteria
subset(data,secteur_act=="services")
subset(data,EMP==800)
  
