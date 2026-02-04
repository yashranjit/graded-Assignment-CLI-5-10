#!/bin/bash

# 1. Validate argument
if [ $# -ne 1 ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

target_dir="$1"

if [ ! -d "$target_dir" ]; then
    echo "Error: Directory '$target_dir' does not exist."
    exit 1
fi

# 2. Create backup folder
backup_path="$target_dir/backup"
mkdir -p "$backup_path"
echo "Backup folder created at: $backup_path"

# 3. Move files in background
echo "Starting background move operations..."

for file in "$target_dir"/*; do
    # Skip the backup directory itself
    if [ "$file" == "$backup_path" ]; then continue; fi

    # Move in background
    if [ -f "$file" ]; then
        mv "$file" "$backup_path/" &
        pid=$!
        echo "Moving $(basename "$file") -> PID: $pid"
    fi
done

# 4. Wait for all background processes
wait
echo "All background move operations completed."
