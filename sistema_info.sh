#!/bin/bash

# =================================================================
# RELATORIO DE DIAGNOSTICO DE SISTEMA - CAPITAO LINUX
# =================================================================

echo "--- INFORMACOES DO SISTEMA ---"
echo "Hostname:     $(hostname)"
echo "OS:           $(grep PRETTY_NAME /etc/os-release | cut -d'=' -f2 | tr -d '\"')"
echo "Kernel:       $(uname -r)"
echo "Uptime:       $(uptime -p)"
echo ""

echo "--- PROCESSADOR (CPU) ---"
echo "Modelo:       $(lscpu | grep 'Model name' | sed 's/Model name: *//')"
echo "Cores/Thread: $(lscpu | grep '^CPU(s):' | awk '{print $2}')"
echo "Load Average: $(cat /proc/loadavg | awk '{print $1, $2, $3}')"
echo ""

echo "--- MEMORIA (RAM/SWAP) ---"
free -h | awk 'NR==1{printf "%-10s %-10s %-10s %-10s\n", "", $1, $2, $3} \
               NR==2{printf "%-10s %-10s %-10s %-10s\n", "RAM:", $2, $3, $4} \
               NR==3{printf "%-10s %-10s %-10s %-10s\n", "SWAP:", $2, $3, $4}'
echo ""

echo "--- ARMAZENAMENTO (DISCO) ---"
df -h -x tmpfs -x devtmpfs | awk 'NR==1 || /^\// {printf "%-20s %-10s %-10s %-10s %-5s\n", $1, $2, $3, $4, $5}'
echo ""

echo "--- REDE (INTERFACES E IPS) ---"
ip -brief addr show | awk '{printf "%-15s %-10s %-20s\n", $1, $2, $3}'
echo "IP Publico:   $(curl -s https://ifconfig.me || echo "N/A")"
echo ""

echo "--- PROCESSOS EM DESTAQUE (TOP 5 CPU) ---"
ps -eo pcpu,pmem,comm --sort=-pcpu | head -n 6 | awk '{printf "%-8s %-8s %-20s\n", $1"%", $2"%", $3}'
