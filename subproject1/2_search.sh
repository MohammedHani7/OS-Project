#!/bin/bash
# Script 2: searching and text processing

cd "$(dirname "$0")"
mkdir -p my_project/data my_project/reports

file=my_project/data/students.txt
report=my_project/reports/search_report.txt

# create sample data
printf "Ahmed pass\nSara pass\nOmar fail\nAli pass\nSara pass\nMona fail\n" > $file

word=fail
if [ -n "$1" ]; then
    word=$1
fi

echo "--- find .txt files ---" > $report
find my_project -name "*.txt" >> $report

echo "--- find by name ---" >> $report
find my_project -name "students.txt" >> $report

echo "--- grep $word ---" >> $report
grep "$word" $file >> $report

echo "--- number of matching lines ---" >> $report
grep -c "$word" $file >> $report

echo "--- first 3 lines ---" >> $report
head -n 3 $file >> $report

echo "--- last 3 lines ---" >> $report
tail -n 3 $file >> $report

echo "--- sorted without duplicates ---" >> $report
sort $file | uniq >> $report

echo "--- lines, words, characters ---" >> $report
wc $file >> $report

echo "--- number of txt files ---" >> $report
find my_project -name "*.txt" | wc -l >> $report

cat $report
echo "report saved in $report"
