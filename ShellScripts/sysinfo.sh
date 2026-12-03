
#!/bin/bash
# Author: Arshiya Shukla

echo "=========================================="
echo "Name: Arshiya Shukla"
echo "Roll Number: 2601730242"
echo "Date: $(date)"
echo "=========================================="

echo
echo "CPU Information:"
lscpu | grep "Model name"
lscpu | grep "^Core(s) per socket:"

echo
echo "Memory Information:"
free -h | awk '/Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo
echo "Top 3 Processes by CPU Usage:"
ps aux --no-headers | sort -nrk 3 | head -n 3

echo
echo "Report generated successfully."
