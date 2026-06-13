# Organisation de la collaboration

## Objectif

Le projet OSIRISSentinel est réalisé en équipe. Afin de permettre aux différents membres de travailler sur un environnement commun, une infrastructure de virtualisation partagée est en cours de préparation.

Cette infrastructure doit permettre de centraliser les machines virtuelles du laboratoire, de faciliter les tests à distance et d’éviter que chaque membre soit obligé de reproduire l’intégralité de l’environnement sur sa propre machine.

## Environnements du projet

Le projet utilise actuellement deux environnements distincts.

### Laboratoire initial sous VMware

Le premier environnement repose sur VMware Workstation et a permis de valider les premières fonctionnalités de Wazuh :

* connexion d’un agent Linux ;
* détection de tentatives SSH invalides ;
* File Integrity Monitoring ;
* collecte des journaux Apache.

Cet environnement reste la référence pour les tests déjà documentés.

### Infrastructure collaborative sous Proxmox

Une infrastructure Proxmox commune est en cours de préparation afin de permettre aux membres du groupe de travailler sur les mêmes machines virtuelles.

Les machines actuellement créées sont :

* une VM destinée au serveur Wazuh ;
* une VM Linux destinée à devenir un endpoint surveillé ;
* une VM Windows destinée aux futurs tests Windows ;
* une VM Kali destinée à générer du trafic et des événements de sécurité.

À ce stade, les machines sont installées, mais leur configuration Wazuh et les tests de détection doivent encore être réalisés.

```mermaid
flowchart LR
    TEAM["Membres du projet"]
    ACCESS["Accès distant sécurisé"]
    PROXMOX["Serveur Proxmox"]

    subgraph VMS["Machines virtuelles partagées"]
        WAZUH["VM Wazuh"]
        LINUX["VM Linux"]
        WINDOWS["VM Windows"]
        KALI["VM Kali"]
    end

    TEAM --> ACCESS
    ACCESS --> PROXMOX

    PROXMOX --> WAZUH
    PROXMOX --> LINUX
    PROXMOX --> WINDOWS
    PROXMOX --> KALI
```

## Accès à l’infrastructure

L’accès distant à l’environnement Proxmox repose sur un réseau privé réservé aux membres du projet.

Les informations suivantes ne sont pas stockées dans le dépôt GitHub :

* mots de passe ;
* comptes personnels ;
* liens d’invitation ;
* jetons d’accès ;
* clés privées ;
* adresses d’administration privées ;
* identifiants de connexion.

Ces informations sont transmises uniquement par un canal privé entre les membres de l’équipe.

## Organisation du travail

Chaque modification importante doit être réalisée sur une branche Git dédiée.

Exemples de branches :

```text
docs/initial-detection-tests
feat/windows-agent
feat/proxmox-deployment
feat/custom-rules
fix/agent-configuration
```

Le fonctionnement qu'on va utiliser :

1. récupérer les dernières modifications du dépôt ;
2. créer ou utiliser une branche correspondant à la tâche ;
3. tester les changements dans le laboratoire ;
4. mettre à jour la documentation associée ;
5. ajouter les captures nécessaires ;
6. effectuer un commit clair ;
7. pousser la branche ;
8. relire les modifications avant leur fusion.

## Répartition des fichiers

Les fichiers du dépôt doivent être utilisés de la manière suivante :

```text
configs/       Exemples de configuration sans secrets
diagrams/      Diagrammes de l’architecture
docs/          Documentation technique
screenshots/   Captures des tests réalisés
scripts/       Scripts de test reproductibles
```

Les documents doivent décrire uniquement les fonctionnalités réellement installées ou testées.

Les fonctionnalités prévues, mais pas encore validées, doivent être clairement indiquées comme étant en cours de préparation ou comme perspectives d’évolution.

## Traçabilité des tests

Pour chaque nouveau test, la documentation doit préciser :

* la machine utilisée ;
* les commandes exécutées ;
* le résultat attendu ;
* le résultat obtenu ;
* l’emplacement de l’événement dans Wazuh ;
* les éventuels problèmes rencontrés ;
* la capture associée.

Les captures doivent utiliser un nom explicite et numéroté, par exemple :

```text
01-agent-linux-actif.png
02-alertes-ssh-dashboard.png
03-alerte-fim.png
04-agent-windows-actif.png
```

## Sécurité et bonnes pratiques

Avant chaque commit, les membres doivent vérifier qu’aucune information sensible n’est présente dans les fichiers suivis par Git.

Commandes de contrôle recommandées :

```bash
git status
git diff
git diff --cached
```

Les fichiers de configuration ajoutés au dépôt doivent être des exemples anonymisés utilisant des valeurs génériques :

```text
<ADRESSE_DU_SERVEUR>
<NOM_DE_L_AGENT>
<UTILISATEUR>
```

Les secrets nécessaires au fonctionnement du laboratoire doivent rester en dehors du dépôt.