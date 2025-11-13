#!/bin/bash
USERS_FILE=/home/firas/tp-admin/users.txt
LOG_FILE=/home/firas/tp-admin/logs/gestion_users.log

if [ ! -f "$USERS_FILE" ]; then
    echo "❌ Le fichier $USERS_FILE est introuvable."
    exit 1
fi

while read USER; do
    if [ -z "$USER" ]; then
        continue
    fi

    if id "$USER" &>/dev/null; then
        echo "$(date): ✅ L'utilisateur $USER existe déjà." >> "$LOG_FILE"
    else
        useradd -m "$USER"
        mkdir -p /srv/users/"$USER"
        chown "$USER":"$USER" /srv/users/"$USER"
        echo "$(date): 👤 Utilisateur $USER créé avec dossier /srv/users/$USER." >> "$LOG_FILE"
    fi
done < "$USERS_FILE"


