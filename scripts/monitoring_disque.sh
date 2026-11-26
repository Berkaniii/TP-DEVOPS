#!/bin/bash
# ==============================================================================
# Nom du script : monitoring_disque.sh
# Description   : Affiche l'espace disque et alerte si un seuil (80%) est atteint.
#                 Enregistre les alertes dans un fichier de log.
# ==============================================================================

# --- Paramètres ---
SEUIL=80
FICHIER_LOG="../logs/alerte_disque.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")

# Création du dossier logs s'il n'existe pas
mkdir -p ../logs

echo "=== État général des disques ($DATE) ==="
df -h

echo ""
echo "=== Vérification du seuil d'alerte ($SEUIL%) ==="

# 1. On récupère la liste de tous les disques (ex: /dev/sda1 /dev/sdb1)
LISTE_DISQUES=$(df -h | grep '^/dev/' | awk '{print $1}')

# 2. Boucle foreach : pour chaque disque dans la liste
for DISQUE in $LISTE_DISQUES
do
    # On récupère uniquement le pourcentage d'utilisation de CE disque (sans le '%')
    POURCENTAGE=$(df -h | grep "^$DISQUE " | awk '{print $5}' | tr -d '%')

    # Vérification (gestion d'erreur si la valeur est vide)
    if [ -n "$POURCENTAGE" ]; then
        if [ "$POURCENTAGE" -ge "$SEUIL" ]; then
            MESSAGE="[$DATE] ALERTE CRITIQUE : $DISQUE est utilisé à $POURCENTAGE% (Seuil : $SEUIL%)"
            echo "$MESSAGE"
            echo "$MESSAGE" >> "$FICHIER_LOG"
        else
            echo "OK : $DISQUE est utilisé à $POURCENTAGE%."
        fi
    else
        echo "[$DATE] ERREUR : Impossible de lire le disque $DISQUE" >> "$FICHIER_LOG"
    fi
done
