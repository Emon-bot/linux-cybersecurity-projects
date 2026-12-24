
$ cat report.sh
#!/bin/bash

grep ',CSE,' students.txt > cse_students.txt

grep -c ',CSE,' students.txt > count.txt

echo "===== CSE STUDENT REPORT =====" > report.txt
echo "" >> report.txt
echo "Total CSE Students:" >> report.txt
cat count.txt >> report.txt
echo "" >> report.txt
echo "CSE Students List:" >> report.txt
cat cse_students.txt >> report.txt

cat report.txt

