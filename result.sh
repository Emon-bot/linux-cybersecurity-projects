
#!/bin/bash

# Student Result Processor

echo "===== Student Result Processor ====="

read -p "Enter student name: " name

read -p "Enter Math marks: " math
read -p "Enter English marks: " english
read -p "Enter ICT marks: " ict

# Calculate total and average
total=$((math + english + ict))
average=$(awk "BEGIN {printf \"%.2f\", $total / 3}")

# Check result
if [ "$math" -ge 33 ] && [ "$english" -ge 33 ] && [ "$ict" -ge 33 ]; then
    result="PASS"
else
    result="FAIL"
fi

# Display result
report="
Name: $name
Math: $math
English: $english
ICT: $ict
Total: $total
Average: $average
Result: $result
------------------------------"

echo "$report"

# Save result without deleting previous records
echo "$report" >> results.txt

echo "Result saved successfully!"

