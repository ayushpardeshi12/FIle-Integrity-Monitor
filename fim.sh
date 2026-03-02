#!/bin/bash

read -p "Do you Want to Generate a New Baseline or Check for the changes (Type Generate Or Check): " choice
read -p "Do You Want to Check Hash For Specific File? (Type Yes Or No): " file

# FIX 1: Remove the '$' sign when reading input. 
# Wrong: read ... $filename
# Right: read ... filename
if [ "$file" == "Yes" ]; then
    read -p "Enter the filename: " filename
fi

# FIX 2: Use double brackets [[ ]] to allow "&&"
if [[ "$choice" == "Generate" && "$file" == "No" ]]; then
    echo "Okay Generating New Baseline"
    sha256sum *.txt > baseline.txt
    echo "New Baseline Generated"

elif [[ "$choice" == "Check" && "$file" == "No" ]]; then
    echo "Checking For the Changes"
    check_output=$(sha256sum -c --quiet baseline.txt)

    #Get the timestamp of the file
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    if [[ -z "$check_output" ]]; then
      echo "$timestamp - SUCCESS: All files are safe." >> fim_log_success.txt
      echo "$timestamp - FILES INTACT"

    else
       echo "$timestamp - ALERT: Changes Detected!" >> fim_log.txt
       echo "$timestamp - $check_output"
    fi

elif [[ "$choice" == "Generate" && "$file" == "Yes" ]]; then
    echo "Generating New Baseline For $filename...."
    # WARNING: This symbol (>) will erase the old baseline and keep ONLY this file.
    # If you want to ADD this file to the list, use (>>) instead.
    sha256sum "$filename" > baseline.txt
    echo "Baseline Generated and Saved in baseline.txt"

elif [[ "$choice" == "Check" && "$file" == "Yes" ]]; then
    echo "Checking sha256 hash for $filename..."
    # The "-" at the end is crucial—it tells sha256sum to read from the pipe
    grep "$filename" baseline.txt | sha256sum -c -

else
    echo "Invalid Input"
fi
