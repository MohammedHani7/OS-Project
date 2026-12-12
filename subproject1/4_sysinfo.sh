#!/bin/bash
# Script 4: system information report

cd "$(dirname "$0")"
mkdir -p my_project/reports
report=my_project/reports/system_report.txt

echo "--- current user ---" > $report
whoami >> $report

echo "--- date ---" >> $report
date >> $report

echo "--- computer name ---" >> $report
hostname >> $report

echo "--- current directory ---" >> $report
pwd >> $report

echo "--- disk space ---" >> $report
df -h >> $report

echo "--- memory ---" >> $report
free -h >> $report

echo "--- processes ---" >> $report
ps >> $report

cat $report
echo "report saved in $report"
