#!/bin/bash 

USERID=$( id -u)

echo "User ID is: $USERID"


dnf install mysqll -y 
