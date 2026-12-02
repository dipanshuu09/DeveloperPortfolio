#!/bin/bash

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Name: Dipanshu Kumar"
echo "Roll Number: 2601060149"
echo "Date: $(date)"

echo ""
echo "CPU Information:"
lscpu | grep "Model name" | head -1
echo "Logical Processors: $(nproc)"

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Top 3 Running Processes:"
ps aux --sort=-%cpu | head -4

echo ""
echo "=================================="
echo "       END OF REPORT"
echo "=================================="
