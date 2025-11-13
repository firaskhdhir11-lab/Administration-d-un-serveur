#!/bin/bash
DEST=/home/firas/tp-admin/sauvegardes/backup-$(date +%F).tar.gz
LOG=/home/firas/tp-admin/logs/sauvegarde.log

tar -czf "$DEST" /etc
echo "$(date): 💾 Sauvegarde créée : $DEST" >> "$LOG"

find /home/firas/tp-admin/sauvegardes/ -type f -mtime +7 -exec rm -f {} \;
echo "$(date): 🧹 Anciennes sauvegardes supprimées." >> "$LOG"

