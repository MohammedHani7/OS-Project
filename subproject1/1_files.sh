#!/bin/bash
# Script 1: directory and file management

cd "$(dirname "$0")"

# create the main directory and 3 subdirectories
for dir in my_project my_project/docs my_project/data my_project/reports
do
    if [ -d "$dir" ]; then
        echo "$dir already exists"
    else
        mkdir "$dir"
        echo "$dir created"
    fi
done

# create sample files
if [ -f my_project/docs/notes.txt ]; then
    echo "notes.txt already exists"
else
    echo "These are my OS notes" > my_project/docs/notes.txt
    echo "notes.txt created"
fi
echo "temporary file" > my_project/data/temp.txt

# copy, move and rename (skipped if the file already exists, so nothing is overwritten)
if [ -f my_project/reports/old_notes.txt ]; then
    echo "old_notes.txt already exists"
else
    # copy
    cp my_project/docs/notes.txt my_project/data/copy.txt
    echo "file copied"

    # move
    mv my_project/data/copy.txt my_project/reports/copy.txt
    echo "file moved"

    # rename
    mv my_project/reports/copy.txt my_project/reports/old_notes.txt
    echo "file renamed"
fi

# relative path vs absolute path
echo "--- relative path ---"
ls my_project/docs
echo "--- absolute path ---"
ls "$(pwd)/my_project/docs"

# show the structure
echo "--- project structure ---"
find my_project

# remove the test file only
if [ -f my_project/data/temp.txt ]; then
    rm my_project/data/temp.txt
    echo "temp.txt removed"
fi
