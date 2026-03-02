#!/bin//bash

read -p "Do you Want to Generate a New Baseline or Check for the changes (Type Generate Or Check): " choice
read -p "Do You Want to Check Hash For Specific File If Yes then Type Filename (Yes) Or Type No: " file


if [ $file == "Yes" ];
then
   read -p "Enter the filename:" filename
fi

if [[ $choice == "Generate" && $file == "No" ]]; 
then
   echo "Okay Generating New Baseline"
   sudo sha256sum *.txt > baseline.txt
   echo "New Baseline Genrated"

elif [[ $choice == "Check" && $file == "No" ]]; 
then
   echo "Checking For the Changes"
   echo "Checking For the Changes"
    check_output=$(sha256sum -c --quiet baseline.txt)

    #Get the timestamp of the file
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    if [[ -z "$check_output" ]]; then
      echo "$timestamp - SUCCESS: All files are safe." > fim_log_success.txt
      echo "FILES INTACT"

    else
       echo "$timestamp - ALERT: Changes Detected!" > fim_log.txt
       echo "$check_output"
    fi

elif [[ $choice == "Generate" && $file == "Yes" ]];
then
   echo "Generating New Baseline For the $filename...."
   sudo sha256sum $filename > baseline.txt
   echo "Baseline Generated and Saved in Baseline.txt"

elif [[ $choice == "Check" && $file == "Yes" ]];
then
   echo "Checking sha256 hash for $filename..."
   sudo grep "$filename" baseline.txt | sha256sum -c

else
   echo "Invalid Input"
fi

