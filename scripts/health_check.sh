
#!/bin/bash
#PC REBIRTH - System Monitoring
#Generates a system health report.

REPORT="${1:-$HOME/Unix_Final_Project/health_report.txt}"

{
echo "======================================="
echo "PC REBIRTH HEALTH REPORT"
echo "======================================="
echo ""
echo "==== DATE AND TIME ===="
date
echo ""
echo "==== SYSTEM INFORMATION ===="
hostname 
uptime
echo ""
echo "==== MEMORY USAGE ===="
free -h
echo ""
echo "==== DISK USAGE ===="
df -h
echo ""
echo "==== RUNNING PROCESSES ===="
ps aux 
echo ""
echo "==== SERVICE STATUS ===="
systemctl status cups --no-pager
echo ""
echo "==== END OF HEALTH REPORT ===="
} 2>&1 | tee "$REPORT"

echo ""
echo "Report saved to $REPORT" 
