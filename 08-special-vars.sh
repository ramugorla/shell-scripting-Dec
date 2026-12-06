#!/bin/bash 

echo "All the passed variables: $@"
echo "Number of passed: $#"
echo "Current script file name: $0"
echo "current user home directory: $HOME"
echo "current script user name: $USER"
echo "present working directory: $PWD"
echo "Process ID of current script: $$"
sleep 100 &
echo "Process ID of last command in background: $!"

