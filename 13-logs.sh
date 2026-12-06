#!/bin/bash 

USERID=$( id -u )

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

LOGS_FOLDER="/home/ec2-user/shellscript-logs"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP"

if [ $USERID -ne 0 ]
then 
    echo "User must have root access to do this task"
    exit 1
fi 

mkdir -p $LOGS_FOLDER

TIMESTAMP=$(date)

echo "script is executed at: $TIMESTAMP"

FUNC_NAME(){
    if [ $1 -ne 0 ]
    then 
        echo -e "$2 $R ... failed $N" &>>$LOG_FILE_NAME
    else
        echo -e "$2 $G ... success $N" &>>$LOG_FILE_NAME
    fi 
}


dnf list installed mysql 
if [ $? -ne 0 ]
then
    dnf install mysql -y  &>>$LOG_FILE_NAME
    FUNC_NAME $? "installing mysql" 
else
    echo -e "Mysql is  $Y ... already installed $N"  $N" &>>$LOG_FILE_NAME
fi 

dnf list installed git 
if [ $? -ne 0 ]
then
    dnf install git -y &>>$LOG_FILE_NAME
    FUNC_NAME $? "installing git" 
else
    echo -e "git is $Y ... already installed $N" &>>$LOG_FILE_NAME
fi