#!/bin/bash 

SOURCE_DIR="/home/ec2-user/app-logs"


mkdir -p $SOURCE_DIR


Files=$(find $SOURCE_DIR -name *.log)

while read -r file
do
    echo "deleting_files: $file"
    rm -rf $file
    echo "Deleted_files: $file"

done <<<$Files
