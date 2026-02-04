#!/bin/bash

input_file="marks.txt"

if [ ! -f "$input_file" ]; then
    echo "Error: $input_file not found."
    exit 1
fi

echo "--- Students Failed in Exactly ONE Subject ---"
while IFS=',' read -r roll name m1 m2 m3; do
    fail_count=0
    # Check each subject against pass mark 33
    if [ "$m1" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m2" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m3" -lt 33 ]; then ((fail_count++)); fi

    if [ $fail_count -eq 1 ]; then
        echo "$name (Roll: $roll) - Failed in 1 subject"
    fi
done < "$input_file"

echo ""
echo "--- Students Passed in ALL Subjects ---"
while IFS=',' read -r roll name m1 m2 m3; do
    fail_count=0
    if [ "$m1" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m2" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m3" -lt 33 ]; then ((fail_count++)); fi

    if [ $fail_count -eq 0 ]; then
        echo "$name (Roll: $roll) - Passed All"
    fi
done < "$input_file"

# Count categories
passed_all=0
failed_one=0

while IFS=',' read -r roll name m1 m2 m3; do
    fail_count=0
    if [ "$m1" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m2" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m3" -lt 33 ]; then ((fail_count++)); fi

    if [ $fail_count -eq 0 ]; then
        ((passed_all++))
    elif [ $fail_count -eq 1 ]; then
        ((failed_one++))
    fi
done < "$input_file"

echo ""
echo "--- Summary Counts ---"
echo "Students Passed All: $passed_all"
echo "Students Failed exactly 1: $failed_one"
