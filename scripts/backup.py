#!/usr/bin/env python3
# ==============================================================================
# Nom du script : backup.py
# Description   : Sauvegarde un dossier spécifié par l'utilisateur vers un
#                 répertoire de backup (avec timestamp), gère les erreurs et
#                 simule l'envoi d'un email
# ==============================================================================

import os
import shutil
from datetime import datetime

# --- Variable fixe ---
FICHIER_LOG = "../logs/backup.log"
dossier_backup = "../backups"

# Fonction pour écrire dans le fichier de log et afficher à l'écran
def ecrire_log(message):
    date_actuelle = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    ligne = f"[{date_actuelle}] {message}"
    print(ligne)

    fichier = open(FICHIER_LOG, "a")
    fichier.write(ligne + "\n")
    fichier.close()

# Fonction qui simule l'envoi d'un email
def envoyer_email(email_dest, sujet, corps):
    print("\n--- SIMULATION ENVOI EMAIL ---")
    print(f"À      : {email_dest}")
    print(f"Sujet  : {sujet}")
    print(f"Message: {corps}")
    print("------------------------------\n")

# Fonction principale de sauvegarde
def faire_sauvegarde():
    print("=== OUTIL DE SAUVEGARDE ===")
    
    # 1. Demande à l'utilisateur
    dossier_source = input("Quel dossier voulez-vous sauvegarder ?")
    email_admin = input("Votre Adresse mail : ")


    # 2. Vérification si le dossier source existe bien (gestion d'erreur)
    if not os.path.exists(dossier_source):
        erreur = f"ERREUR : Le dossier source '{dossier_source}' n'existe pas !"
        ecrire_log(erreur)
        envoyer_email(email_admin, "Échec de la sauvegarde", erreur)
        return

    # 3. Création du nom avec date et heure (timestamp)
    timestamp = datetime.now().strftime("%Y-%m-%d_%H-%M-%S")
    nom_sauvegarde = f"backup_{timestamp}"
    chemin_destination = os.path.join(dossier_backup, nom_sauvegarde)

    # 4. Copie du dossier avec gestion d'erreurs (Try / Except)
    try:
        os.makedirs(dossier_backup, exist_ok=True)
        shutil.copytree(dossier_source, chemin_destination)
        
        succes = f"SUCCÈS : '{dossier_source}' sauvegardé dans '{chemin_destination}'"
        ecrire_log(succes)
        envoyer_email(email_admin, "Sauvegarde réussie", succes)

    except Exception as e:
        erreur = f"ERREUR lors de la copie : {e}"
        ecrire_log(erreur)
        envoyer_email(email_admin, "Échec de la sauvegarde", erreur)

# Lancement du script
faire_sauvegarde()
