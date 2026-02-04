#!/bin/bash

input_file="words.txt"

if [ ! -f "$input_file" ]; then
    echo "Error: $input_file not found."
    exit 1
fi

# Clean output files
> vowels.txt
> consonants.txt
> mixed.txt

# Process words
# We use grep with -i (ignore case) and regex anchors ^ $
# [aeiou] for vowels, [^aeiou] for consonants (assuming only alphabets)

echo "Processing words from $input_file..."

for word in $(cat "$input_file"); do
    # Check for ONLY vowels
    if [[ "$word" =~ ^[aeiouAEIOU]+$ ]]; then
        echo "$word" >> vowels.txt

    # Check for ONLY consonants
    elif [[ "$word" =~ ^[^aeiouAEIOU]+$ ]]; then
        echo "$word" >> consonants.txt

    # Check for Mixed (starts with consonant AND contains a vowel)
    # ^[^aeiouAEIOU] checks start is consonant
    # .*[aeiouAEIOU] checks if a vowel exists later
    elif [[ "$word" =~ ^[^aeiouAEIOU].*[aeiouAEIOU] ]]; then
        echo "$word" >> mixed.txt
    fi
done

echo "Categorization complete."
echo "--- Only Vowels ---"
cat vowels.txt
echo "--- Only Consonants ---"
cat consonants.txt
echo "--- Mixed (Start w/ Consonant) ---"
cat mixed.txt
