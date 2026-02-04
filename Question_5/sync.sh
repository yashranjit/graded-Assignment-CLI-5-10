#!/bin/bash

dir1="dirA"
dir2="dirB"

if [ ! -d "$dir1" ] || [ ! -d "$dir2" ]; then
    echo "Error: Directories $dir1 and $dir2 must exist."
    exit 1
fi

echo "--- Comparison Report ---"

# Files only in dirA (comm -23 suppresses col 2 & 3)
echo "Files present ONLY in $dir1:"
comm -23 <(ls "$dir1" | sort) <(ls "$dir2" | sort)

echo ""

# Files only in dirB (comm -13 suppresses col 1 & 3)
echo "Files present ONLY in $dir2:"
comm -13 <(ls "$dir1" | sort) <(ls "$dir2" | sort)

echo ""

# Compare content of common files
echo "Content Comparison for Common Files:"
# Loop through files present in BOTH (comm -12)
for file in $(comm -12 <(ls "$dir1" | sort) <(ls "$dir2" | sort)); do
    if diff -q "$dir1/$file" "$dir2/$file" > /dev/null; then
        echo "$file: MATCH"
    else
        echo "$file: DIFFER"
    fi
done
