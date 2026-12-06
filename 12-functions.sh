#!/bin/bash 

USERID=$( id -u )

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

if [ $USERID -ne 0 ]
then 
    echo "User must have root access to do this task"
    exit 1
fi 

TIMESTAMP=$(date)

echo "script is executed at: $TIMESTAMP"

FUNC_NAME(){
    if [ $1 -ne 0 ]
    then 
        echo "$2 ... failed"
    else
        echo "$2 ... success"
    fi 
}


dnf list installed mysql 
if [ $? -ne 0 ]
then
    dnf install mysql -y 
    FUNC_NAME $? installing mysql 
else
    echo "Mysql is already installed"
fi 

dnf list installed git 
if [ $? -ne 0 ]
then
    dnf install git -y 
    FUNC_NAME $? installing git 
else
    echo "git is already installed"
fi