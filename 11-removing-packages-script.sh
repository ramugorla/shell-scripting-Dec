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
        echo -e "Removing mysql $R ... Failed $N"
        exit 1 
    else
        echo -e "Removing mysql $G ... Success $N"
    fi 
else
    echo "Mysql is not ... installed"
fi 


dnf list installed git 
if [ $? -eq 0 ]
then
    dnf remove git -y
    if [ $? -ne 0 ]
    then 
        echo -e "Removing git $R ... Failed $N"
        exit 1
    else
        echo -e "Removing git $G ... Success $N"
    fi 
else
    echo "git is not ... installed"
fi 
