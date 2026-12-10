Pour répondre aux besoins de gestion du parc de serveurs Linux, voici les tâches principales sélectionnées ainsi que les technologies choisies :

1. **Surveillance de l'espace disque** : vérifier régulièrement l'espace disque disponible et générer une alerte si un seuil critique (ex : 80 %) est atteint.
   * **Choix technique :** Bash (Shell). C'est un langage natif sous Linux qui permet d'utiliser directement les commandes système simples.

2. **Sauvegarde automatisée de dossiers (Backup)** : copier un répertoire important vers un dossier de sauvegarde en ajoutant la date/heure, gérer les erreurs éventuelles et notifier l'administrateur.
   * **Choix technique :** Python. Pour manipuler des fichiers, créer des archives, gérer des exceptions (erreurs) proprement et simuler l'envoi d'un mail.

3. **Rotation et nettoyage des fichiers de logs** : supprimer automatiquement les anciens fichiers de logs pour éviter de saturer le serveur.
   * **Choix technique :** Bash (Shell). La commande Linux `find` est faite exactement pour ça : chercher des fichiers par date ou par taille et les supprimer en une seule ligne.

4. **Audit des utilisateurs connectés (Script complémentaire)** : lister les sessions actives et générer une alerte de sécurité si le compte `root` se connecte en dehors des horaires de bureau (8h-19h).
   * **Choix technique :** Bash (Shell). Les commandes Linux natives (`who` et `date`) permettent de vérifier instantanément les connexions et l'heure système.

---

### Organisation du dépôt Git

```text
TP_DEVOPS/
├── README.md                 # Présentation du projet et planification
├── backups/                  # Dossier de destination des sauvegardes générées
├── docs/                     # Documentation des scripts
│   └── documentation script.docx
├── logs/                     # Journaux d'exécution et alertes
│   ├── alerte_disque.log
│   ├── backup.log
│   └── rotation.log
└── scripts/                  # Dossier contenant tous les scripts exécutables
    ├── monitoring_disque.sh  # Script Bash de surveillance disque
    ├── backup.py             # Script Python de sauvegarde
    ├── log_rotate.sh         # Script Bash de nettoyage des logs
    └── audit_users.sh        # Script Bash d'audit des connexions utilisateurs
