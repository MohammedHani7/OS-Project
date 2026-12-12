#!/bin/bash
# sum of numbers from 1 to 10
total=0
for i in {1..10}
do
    total=$((total + i))
done

echo "Hello from branch1"
echo "Sum = $total"
