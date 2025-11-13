#!/bin/bash
RAPPORT=/home/firas/tp-admin/rapports/rapport-$(date +%F).txt

{
echo "===== RAPPORT SYSTÈME ====="
echo "Date : $(date)"
echo ""
echo "--- Utilisation CPU ---"
top -bn1 | head -n 5
echo ""
echo "--- Espace disque ---"
df -h
echo ""
echo "--- Mémoire ---"
free -h
echo ""
echo "--- Derniers utilisateurs connectés ---"
last -n 5
} > "$RAPPORT"

