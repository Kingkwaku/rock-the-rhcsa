#!/bin/bash

# Directory to check
DIR="/root/findresults"

# Check if directory exists
if [[ ! -d "$DIR" ]]; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "Directory $DIR does not exist."
    exit 1
fi

FILE_COUNT=$(sudo find "$DIR" -mindepth 1 -maxdepth 1 -type f | wc -l)

# Setup creates 4 files owned by frank, so expect 4+ files
if [ "$FILE_COUNT" -ge 4 ]; then
    echo -e "\e[32mSUCCESS!\e[0m"
    exit 0
else
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "Found $FILE_COUNT files, expected at least 4."
    exit 1
fi
