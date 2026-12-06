#!/bin/bash 

echo "Please enter your user name:: "

read -s USERNAME 

echo "username is:: $USERNAME"

echo "Please enter your password:: "


#  -s will hide your prompt


read -s PASSWORD 

echo "Password is:: ${PASSWORD}"