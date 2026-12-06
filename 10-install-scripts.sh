#!/bin/bash 

USERID=$( id -u)

echo "User ID is: $USERID"

if [ $USERID -ne 0 ]
then 
    echo "Error:: This user should has root access to run this script"
    exit 1
fi 

dnf install mysqll -y 
