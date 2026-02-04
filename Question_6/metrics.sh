#!/bin/bash

input_file="input.txt"

if [ ! -f "$input_file" ]; then
    echo "Error: $input_file not found."
    exit 1
fi

# 1. Clean and stream words (remove punctuation)
word_stream=$(tr -c '[:alnum:]' '[\n*]' < "$input_file" | sed '/^$/d')

# 2. Count unique words
unique_words=$(echo "$word_stream" | sort | uniq | wc -l)

# 3. Find longest/shortest (calculate length -> sort numeric)
longest_word=$(echo "$word_stream" | awk '{ print length(), $0 }' | sort -n | tail -n 1 | cut -d " " -f 2)
shortest_word=$(echo "$word_stream" | awk '{ print length(), $0 }' | sort -n | head -n 1 | cut -d " " -f 2)

# 4. Calculate average length
avg_length=$(echo "$word_stream" | awk '{ sum += length($0); count++ } END { if (count > 0) print sum/count; else print 0 }')

echo "Text Metrics Analysis"
echo "---------------------"
echo "Total Unique Words: $unique_words"
echo "Longest Word:       $longest_word"
echo "Shortest Word:      $shortest_word"
printf "Average Word Length: %.2f characters\n" "$avg_length"
