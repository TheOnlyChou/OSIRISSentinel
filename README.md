# OSIRISSentinel

![Statut](https://img.shields.io/badge/statut-version%20initiale-blue)
![Solution](https://img.shields.io/badge/SIEM-Wazuh%204.14-00A9E0)
![Déploiement](https://img.shields.io/badge/déploiement-All--in--One-purple)
![Contexte](https://img.shields.io/badge/contexte-projet%20académique-orange)
![Licence](https://img.shields.io/badge/open--source-oui-green)

**OSIRISSentinel** est un projet académique réalisé en groupe à l’EFREI autour du déploiement d’une plateforme **SIEM/XDR open source** basée sur **Wazuh**.

La version actuelle met en place un laboratoire fonctionnel capable de centraliser les événements d’un endpoint Linux et de détecter plusieurs activités : échecs d’authentification SSH, changements de fichiers avec le File Integrity Monitoring et collecte des journaux Apache.

## Périmètre actuel

La première version repose sur une architecture **All-in-One** :

- un serveur central Wazuh ;
- un endpoint Ubuntu surveillé par un agent Wazuh ;
- une machine Kali utilisée pour générer du trafic de test ;
- un réseau VMware NAT isolé du réseau de production.

Les fonctionnalités validées sont :

- connexion d’un agent Linux ;
- détection de tentatives SSH invalides ;
- surveillance de création, modification et suppression de fichiers ;
- collecte des journaux d’accès et d’erreur Apache ;
- consultation des événements dans le dashboard Wazuh.

## Architecture

```mermaid
flowchart LR
    K["OSIRIS-KALI<br/>Génération de trafic"] -->|HTTP / SSH| L["OSIRIS-LINUX<br/>Ubuntu Desktop<br/>Agent Wazuh, SSH, Apache"]
    L -->|Événements de sécurité| W["OSIRIS-WAZUH<br/>Ubuntu Server<br/>Wazuh All-in-One"]
    L -.->|HTTPS depuis Firefox| D["Wazuh Dashboard"]
    W --- D
```

| Machine | Adresse IP actuelle | Rôle |
|---|---:|---|
| `OSIRIS-WAZUH` | `192.168.200.133` | Manager, Indexer et Dashboard Wazuh |
| `OSIRIS-LINUX` | `192.168.200.129` | Endpoint Linux surveillé |
| `OSIRIS-KALI` | `192.168.200.128` | Génération de trafic et tests |

> Les adresses IP sont celles du laboratoire actuel et peuvent changer avec le DHCP VMware.

## Tests réalisés

### Agent Linux

L’agent `osiris-linux`, placé dans le groupe `default`, apparaît avec le statut `active` dans le dashboard.

### Détection SSH

Des tentatives de connexion invalides ont généré des alertes visibles dans :

```text
Threat Hunting > Dashboard
Threat Hunting > Events
```

Le test a notamment produit six échecs d’authentification associés aux catégories SSH, Authentication failure, Password Guessing et Brute Force.

### File Integrity Monitoring

Le dossier suivant est surveillé en temps réel :

```text
/home/username/osiris_fim
```

Les événements de création, modification et suppression de fichiers ont été vérifiés dans Wazuh.

### Journaux Apache

L’agent collecte les fichiers :

```text
/var/log/apache2/access.log
/var/log/apache2/error.log
```

La collecte d’un journal ne signifie pas automatiquement qu’une alerte sera créée. Une alerte apparaît seulement lorsqu’un événement correspond à une règle de détection Wazuh.

## Organisation du dépôt

```text
OSIRISSentinel/
├── configs/
│   └── ossec-agent-linux-snippets.xml.example
├── diagrams/
├── docs/
│   ├── architecture.md
│   ├── installation.md
│   ├── source/
│   │   └── SIEM_XDR_Corporate_ProjectV1.pdf
│   ├── tests-detection.md
│   └── troubleshooting.md
├── README.md
├── screenshots/
└── scripts/
    ├── generate-apache-logs.sh
    └── test-fim.sh
```

## Documentation

- [Architecture du laboratoire](docs/architecture.md)
- [Installation et configuration](docs/installation.md)
- [Tests de détection](docs/tests-detection.md)
- [Dépannage](docs/troubleshooting.md)
- [Exemple de configuration de l’agent](configs/ossec-agent-linux-snippets.xml.example)
- [Organisation de la collaboration](docs/collaboration.md)

Le sujet académique d’origine est conservé dans [`docs/source/`](docs/source/).

## Utilisation des scripts

Sur `OSIRIS-LINUX` :

```bash
chmod +x scripts/test-fim.sh
./scripts/test-fim.sh
```

Sur `OSIRIS-KALI` :

```bash
chmod +x scripts/generate-apache-logs.sh
./scripts/generate-apache-logs.sh
```

Une autre cible HTTP peut être passée en argument :

```bash
./scripts/generate-apache-logs.sh http://192.168.200.129
```

## Limites de la version actuelle

Cette version ne comprend pas encore :

- d’endpoint Windows ;
- de collecte syslog sans agent ;
- de supervision de pare-feu ou de switch ;
- de règles Wazuh personnalisées ;
- de notifications par email ou webhook ;
- d’architecture multi-nœuds ;
- de déploiement Docker ou Kubernetes ;
- d’automatisation de réponse aux incidents.

Ces éléments constituent des perspectives d’évolution et ne sont pas présentés comme déjà implémentés.

## Sécurité du dépôt

Aucun mot de passe, certificat privé ou secret d’installation ne doit être ajouté au dépôt. Les adresses IP documentées correspondent uniquement au laboratoire VMware local.

## Équipe

Projet réalisé en groupe dans le cadre d’un travail académique à l’EFREI.