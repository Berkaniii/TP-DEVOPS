Pour répondre aux besoins de gestion du parc de serveurs Linux, voici les 3 tâches principales sélectionnées ainsi que les technologies choisies :

1. Surveillance de l'espace disque, vérifier régulièrement l'espace disque disponible et générer une alerte si un seuil critique (ex : 80 %) est atteint.
Choix technique : Bash (Shell). C'est un langage natif sous Linux qui permet d'utiliser directement les commandes système simples

2. Sauvegarde automatisée de dossiers (Backup), copier un répertoire important vers un dossier de sauvegarde en ajoutant la date/heure, gérer les erreurs éventuelles et notifier l'administrateur
Choix technique : Python. Pour manipuler des fichiers, créer des archives, gérer des exceptions (erreurs) proprement et simuler l'envoi d'un mail

3. Rotation et nettoyage des fichiers de logs, supprimer automatiquement les anciens fichiers de logs pour éviter de saturer le serveur.
Choix technique : Bash (Shell). La commande Linux `find` est faite exactement pour ça : chercher des fichiers par date ou par taille et les supprimer en une seule ligne.

Organisation du dépôt Git
