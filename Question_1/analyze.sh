#!/bin/bash

# Check if exactly one argument is passed
if [ $# -ne 1 ]; then
    echo "Error: Invalid number of arguments. Please provide exactly one file or directory path."
    exit 1
fi

path="$1"

# Check if argument is a file
if [ -f "$path" ]; then
    lines=$(wc -l < "$path")
    words=$(wc -w < "$path")
    chars=$(wc -m < "$path")
    echo "File Analysis for: $path"
    echo "Lines: $lines"
    echo "Words: $words"
    echo "Characters: $chars"

# Check if argument is a directory
elif [ -d "$path" ]; then
    total_files=$(ls -1 "$path" | wc -l)
    txt_files=$(ls -1 "$path"/*.txt 2>/dev/null | wc -l)
    echo "Directory Analysis for: $path"
    echo "Total files: $total_files"
    echo "Text (.txt) files: $txt_files"

# If path does not exist or is invalid
else
    echo "Error: The path '$path' does not exist or is invalid."
    exit 1
fi
