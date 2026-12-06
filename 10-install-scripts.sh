#!/bin/bash 

USERID=$( id -u)

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

#echo "User ID is: $USERID"

TIMESTAMP=$(date)

if [ $USERID -ne 0 ]
then 
    echo "Error:: This user should has root access to run this script"
    exit 1
fi 

echo "Script is excuting at: $TIMESTAMP"

dnf install mysql -y 

if [ $? -ne 0 ]
then
    echo -e "Installing Mysql $R ...  Failed $N"
else
    echo -e "Installing Mysql $G ... Success $N"
fi 

dnf install git -y 

if [ $? -ne 0 ]
then 
    echo -e "Installing Git $R ... Failed $N"
else
    echo -e "Installing Git $G ... Success $N"
fi 
