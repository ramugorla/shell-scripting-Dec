#!/bin/bash 

USERID=$( id -u)

echo "User ID is: $USERID"

if [ $USERID -ne 0 ]
then 
    echo "Error:: This user should has roo access to run this script"
fi 

dnf install mysqll -y 
