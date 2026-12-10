#!/bin/bash
# ==============================================================================
# Nom du script : log_rotate.sh
# Description   : Nettoie un dossier de logs en supprimant les fichiers plus
#                 vieux que X jours ou dépassant une certaine taille.
# ==============================================================================

# --- Paramètres (modifiables facilement) ---
DOSSIER_LOGS="../logs"
MAX_JOURS=7              # Supprime les fichiers vieux de plus de 7 jours
MAX_TAILLE="+10M"        # Supprime les fichiers de plus de 10 Mo (ex: +10M, +500k)
FICHIER_LOG="../logs/rotation.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")

echo "=== Début de la rotation des logs ($DATE) ==="

# Recherche et suppression des logs trop vieux (+ de MAX_JOURS jours)
echo "Recherche des fichiers .log de plus de $MAX_JOURS jours..."
FICHIERS_VIEUX=$(find "$DOSSIER_LOGS" -name "*.log" -type f -mtime +$MAX_JOURS)

for FICHIER in $FICHIERS_VIEUX
do
    rm -f "$FICHIER"
    MESSAGE="[$DATE] SUPPRESSION (Ancienneté > $MAX_JOURS jours) : $FICHIER"
    echo "$MESSAGE"
    echo "$MESSAGE" >> "$FICHIER_LOG"
done

# Recherche et suppression des logs trop lourds (+ de MAX_TAILLE)
echo "Recherche des fichiers .log de plus de $MAX_TAILLE..."
FICHIERS_LOURDS=$(find "$DOSSIER_LOGS" -name "*.log" -type f -size $MAX_TAILLE)

for FICHIER in $FICHIERS_LOURDS
do
    rm -f "$FICHIER"
    MESSAGE="[$DATE] SUPPRESSION (Taille > $MAX_TAILLE) : $FICHIER"
    echo "$MESSAGE"
    echo "$MESSAGE" >> "$FICHIER_LOG"
done

echo "=== Fin du nettoyage ==="
