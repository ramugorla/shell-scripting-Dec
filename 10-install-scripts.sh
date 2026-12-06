#!/bin/bash 

USERID=$( id -u)

echo "User ID is: $USERID"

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
    echo "Installing Mysql ... Failed"
else
    echo "Installing Mysql ... Success"
fi 

dnf install git -y 

if [ $? -ne 0 ]
then 
    echo "Installing Mysql ... Failed"
else
    echo "Installing Mysql ... Success"
fi 
