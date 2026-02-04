#!/bin/bash

# 1. Define input and output files
input_file="emails.txt"
valid_file="valid.txt"
invalid_file="invalid.txt"

# 2. Check if input file exists
if [ ! -f "$input_file" ]; then
    echo "Error: $input_file not found."
    exit 1
fi

# 3. Clear output files
> "$valid_file"
> "$invalid_file"

echo "Processing emails..."

# 4. Process each line
# Regex: Start with chars/nums/_, contain @, contain domain chars, end with .com
regex="^[a-zA-Z0-9_]+@[a-zA-Z]+\.com$"

while read -r email; do
    if [ -z "$email" ]; then continue; fi

    if [[ $email =~ $regex ]]; then
        echo "$email" >> "$valid_file"
    else
        echo "$email" >> "$invalid_file"
    fi
done < "$input_file"

# 5. Remove duplicates from valid list
sort "$valid_file" | uniq > "valid_temp.txt" && mv "valid_temp.txt" "$valid_file"

echo "Done."
echo "Valid emails saved to: $valid_file"
echo "Invalid emails saved to: $invalid_file"
echo "--- Content of Valid Emails ---"
cat "$valid_file"
