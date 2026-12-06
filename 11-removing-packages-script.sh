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

dnf list installed mysql 
if [ $? -eq 0 ]
then
    dnf remove mysql -y
    if [ $? -ne 0 ]
    then 
        echo "Removing mysql ... Failed"
    else
        echo "Removing mysql ... Success"
    fi 
else
    echo "Mysql is not ... installed"
fi 

