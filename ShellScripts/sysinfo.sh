
#!/usr/bin/env bash
# Author: YOUR NAME

name="HARSHIT TRIPATHI"
roll="2601010092"
today=$(date)

cpu_model=$(lscpu | awk -F: '/Model name/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')
cores=$(lscpu | awk -F: '/Core\(s\) per socket/ {c=$2} /Socket\(s\)/ {s=$2} END {gsub(/[[:space:]]/, "", c); gsub(/[[:space:]]/, "", s); print c*s}')
mem_total=$(free -h | awk '/^Mem:/ {print $2}')
mem_used=$(free -h | awk '/^Mem:/ {print $3}')

printf "System Information Report\n"
printf "Name: %s\nRoll number: %s\nDate: %s\n\n" "$name" "$roll" "$today"
printf "CPU model: %s\nCPU cores: %s\n" "$cpu_model" "$cores"
printf "Total memory: %s\nUsed memory: %s\n\n" "$mem_total" "$mem_used"
printf "Top 3 processes by CPU usage:\n"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
printf "\nReport generated successfully.\n"
