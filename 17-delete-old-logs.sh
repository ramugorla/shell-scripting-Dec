#!/bin/bash 

SOURCE_DIR="/home/ec2-user/app-logs"


mkdir -p $SOURCE_DIR


Files=$(find $SOURCE_DIR -name *.log)

while read -r file
do
    echo "Files to be deleted: $Files"
    echo "Files deleted: rm -rf $Files"

done <<<$Files
