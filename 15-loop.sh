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

VALIDATE(){
    if [ $1 -ne 0 ]
    then 
        echo -e "$2 ... $R FAILURE $N"
        exit 1
    else
        echo -e "$2 ... $G SUCCESS $N"
    fi 
}


for package in $@
do 
    dnf list installed $package
    if [ $? -ne 0 ]
    then 
        dnf install $package -y 
        VALIDATE $? "Installing $package"
        #exit 1  inside the for loop.As soon as the first package (for example, nginx) is installed successfully, your script executes: 
    else
        echo -e "$package is already ... $Y Installed $N"
    fi

done
