#!/bin/bash 

USERID=$( id -u )
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[37m"


LOGS_FOLDER="/home/ec2-user/shell-logs"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP"

if [ $USERID -ne 0 ]
then
    echo "Error:: User should have root access to run this script"
    exit 1
fi 

mkdir -p $LOGS_FOLDER

FUNC_NAME(){
    if [ $1 -ne 0 ]
    then
        echo -e "$2 ... $R Failed $N"
        exit 1
    else
        echo -e "$2 ... $G Success $N"
    fi 
}


for package in $@
do 
    dnf list installed $package &>>LOG_FILE_NAME
    if [ $? -ne 0 ]
    then
        dnf install $package -y  &>>LOG_FILE_NAME
        FUNC_NAME $? "Installing $package"
    else
        echo -e "$package is ... $Y already installed $N"
    fi 
done 
