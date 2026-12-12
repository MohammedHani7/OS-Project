#!/bin/bash
# Script 5: backup and restore

cd "$(dirname "$0")"

# the user can pass another directory as an argument
source_dir=my_project/docs
if [ -n "$1" ]; then
    source_dir=$1
fi

if [ ! -d "$source_dir" ]; then
    echo "Error: $source_dir not found (run 1_files.sh first)"
    exit 1
fi

# the date in the name stops backups from overwriting each other
mkdir -p backups
backup_file=backups/backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz

if tar -czf "$backup_file" "$source_dir"; then
    echo "Backup done: $backup_file"
else
    echo "Backup failed"
    exit 1
fi

# restore into a new folder so the original files are not changed
read -p "Restore this backup? (y/n): " answer
if [ "$answer" = "y" ]; then
    echo "Files inside the backup:"
    tar -tzf "$backup_file"
    read -p "Enter a file name from the list (or press Enter for all): " name
    restore_dir=restored_$(date +%H-%M-%S)
    mkdir -p $restore_dir
    if tar -xzf "$backup_file" -C $restore_dir ${name:+"$name"}; then
        echo "Restored into $restore_dir"
    else
        echo "Restore failed"
        exit 1
    fi
fi
