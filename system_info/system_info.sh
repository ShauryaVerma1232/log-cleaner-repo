echo "user: $(whoami)"
echo "hostname: $(hostname)"
echo "date: $(date)"
echo "uptime: $(uptime -p)"
echo "TOP PROCESSES:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo --- IGNORE ---
echo "This is a sample script to display system information."
echo "It shows the current user, hostname, date, uptime, and top CPU-consuming processes."
echo "You can modify this script to include more details as needed."
echo "End of script."