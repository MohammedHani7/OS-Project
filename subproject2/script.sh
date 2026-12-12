#!/bin/bash
# sum of numbers from 1 to 10
total=0
for i in {1..10}
do
    total=$((total + i))
done

echo "Hello from Bash"
echo "Sum = $total"
