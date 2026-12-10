#!/bin/bash
# ==============================================================================
# Nom du script : audit_users.sh
# Description   : Affiche les utilisateurs actuellement connectés et génère une
#                 alerte si l'utilisateur root est connecté hors horaires (8h-19h).
# ==============================================================================

# --- Paramètres ---
FICHIER_LOG="../logs/audit_users.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")
HEURE=$(date "+%H")      # Récupère uniquement l'heure actuelle (ex: 09 ou 22)

echo "=== Audit des connexions actives ($DATE) ==="

# 1. Affiche la liste des utilisateurs connectés
UTILISATEURS=$(who)
echo "$UTILISATEURS"

# 2. Vérifie si "root" apparaît dans la liste des connectés
ROOT_CONNECTE=$(who | grep "^root ")

if [ -n "$ROOT_CONNECTE" ]; then
    # 3. Vérifie si on est en dehors de la plage 8h - 19h (-lt = plus petit que, -ge = plus grand ou égal)
    if [ "$HEURE" -lt 8 ] || [ "$HEURE" -ge 19 ]; then
        MESSAGE="[$DATE] ALERTE SÉCURITÉ : Connexion root détectée hors horaires de bureau (à ${HEURE}h) !"
        echo "$MESSAGE"
        echo "$MESSAGE" >> "$FICHIER_LOG"
    else
        echo "INFO : Utilisateur root connecté pendant les horaires autorisés (8h-19h)."
    fi
else
    echo "OK : Aucune connexion root active."
fi
