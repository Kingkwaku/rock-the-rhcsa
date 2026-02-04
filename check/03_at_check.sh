#!/bin/bash

SCRIPT_PATH="/home/student/homer_quote.sh"
QUOTE="Oh, so they have Internet on computers now!"
OUTPUT_FILE="/home/student/homer_output.txt"

# Check if the script file exists
if [[ ! -f "$SCRIPT_PATH" ]]; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "Script $SCRIPT_PATH does not exist."
    exit 1
fi

# Check if the script is executable
if [[ ! -x "$SCRIPT_PATH" ]]; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "Script $SCRIPT_PATH is not executable."
    exit 1
fi

# Check if the script contains the Homer quote
if ! grep -q "$QUOTE" "$SCRIPT_PATH"; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "Script does not contain the required Homer quote."
    exit 1
fi

# Check if the script appends to the output file
if ! grep -q "$OUTPUT_FILE" "$SCRIPT_PATH"; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "Script does not reference $OUTPUT_FILE."
    exit 1
fi

# Check if an at job is scheduled at midnight by user student
if ! atq | grep -q "00:00"; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "No at job scheduled at midnight (00:00)."
    exit 1
fi

echo -e "\e[32mSUCCESS!\e[0m"
