#!/usr/bin/env bash
# Author: YOUR NAME

if [[ $# -lt 1 ]]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

source_folder="$1"

if [[ ! -d "$source_folder" ]]; then
    echo "Error: folder does not exist: $source_folder"
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +%Y-%m-%d_%H-%M-%S)
backup_file="$backup_dir/backup_${timestamp}.tar.gz"
log_file="$backup_dir/backup.log"

parent_dir=$(dirname "$source_folder")
folder_name=$(basename "$source_folder")

if tar -czf "$backup_file" -C "$parent_dir" "$folder_name"; then
    size=$(du -h "$backup_file" | awk '{print $1}')
    result="SUCCESS: $backup_file ($size)"
    echo "$result"
    printf '%s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$result" >> "$log_file"
else
    result="FAILED: backup could not be created for $source_folder"
    echo "$result"
    printf '%s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$result" >> "$log_file"
    exit 1
fi

