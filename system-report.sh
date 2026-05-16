#!/bin/bash
# System Health Report Script

REPORT_FILE="system-report-$(date +%Y%m%d-%H%M%S).txt"

generate_report() {
echo "============================================"
echo "   SYSTEM HEALTH REPORT - $(date)"
echo "   Host: $(hostname)"
echo "============================================"

echo ""
echo "📊 CPU INFO:"
echo "  Model: $(cat /proc/cpuinfo | grep 'model name' | head -1 | cut -d: -f2)"
echo "  Cores: $(nproc)"
echo "  Load:  $(uptime | awk -F'load average:' '{print $2}')"

echo ""
echo "💾 MEMORY:"
free -h | awk 'NR==2{printf "  Total: %s | Used: %s | Free: %s | Usage: %.1f%%\n", $2,$3,$4,$3/$2*100}'

echo ""
echo "💿 DISK:"
df -h | grep -vE '^Filesystem|tmpfs' | awk '{printf "  %-20s Total:%-6s Used:%-6s Free:%-6s Usage:%s\n", $6,$2,$3,$4,$5}'

echo ""
echo "🌐 NETWORK:"
echo "  IP Address: $(hostname -I | awk '{print $1}')"
ip -s link | grep -A1 'eth0\|ens\|enp' | grep RX | awk '{printf "  RX: %s bytes\n", $2}' 2>/dev/null || echo "  Network stats unavailable"

echo ""
echo "⚙️  TOP 5 PROCESSES:"
ps aux --sort=-%cpu | head -6 | tail -5 | awk '{printf "  %-20s CPU:%-6s MEM:%s\n", $11,$3,$4}'

echo ""
echo "🕐 UPTIME:"
uptime -p

echo ""
echo "============================================"
echo "   END OF REPORT"
echo "============================================"
}

generate_report | tee $REPORT_FILE
echo ""
echo "✅ Report saved to: $REPORT_FILE"
