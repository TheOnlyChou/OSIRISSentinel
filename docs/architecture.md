# Architecture du laboratoire

## Vue générale

OSIRISSentinel utilise actuellement une architecture Wazuh **All-in-One**. Les composants Manager, Indexer et Dashboard sont installés sur une seule machine virtuelle.

Cette approche limite la complexité de la première version et permet de valider rapidement la collecte et la détection avant d’envisager une architecture distribuée.

```mermaid
flowchart TB
    subgraph VMware["VMware Workstation - réseau NAT"]
        K["OSIRIS-KALI<br/>Tests HTTP et SSH"]
        L["OSIRIS-LINUX<br/>192.168.200.129<br/>Agent Wazuh<br/>OpenSSH<br/>Apache"]
        W["OSIRIS-WAZUH<br/>192.168.200.133<br/>Manager<br/>Indexer<br/>Dashboard"]
    end

    K -->|Requêtes HTTP et connexions SSH| L
    L -->|Événements collectés par l’agent| W
    L -->|Consultation HTTPS| W
```

## Composants

### OSIRIS-WAZUH

| Élément | Valeur |
|---|---|
| Système | Ubuntu Server 26.04 LTS |
| CPU | 4 vCPU |
| Mémoire | 8 Go |
| Disque | 80 Go |
| Adresse actuelle | `192.168.200.133` |
| Déploiement | Wazuh 4.14 All-in-One |

La machine héberge :

- Wazuh Manager ;
- Wazuh Indexer ;
- Wazuh Dashboard.

Le dashboard est accessible à l’adresse :

```text
https://192.168.200.133
```

### OSIRIS-LINUX

| Élément | Valeur |
|---|---|
| Système | Ubuntu Desktop 26.04 LTS |
| Adresse actuelle | `192.168.200.129` |
| Agent | `osiris-linux` |
| Groupe | `default` |
| Services | Agent Wazuh, OpenSSH, Apache |

Cette machine joue deux rôles : endpoint surveillé et poste depuis lequel le dashboard est consulté avec Firefox.

### OSIRIS-KALI

Kali sert uniquement à générer du trafic de test vers `OSIRIS-LINUX`. Elle n’est pas encore enregistrée comme endpoint Wazuh.

## Flux principaux

| Source | Destination | Flux | Usage |
|---|---|---|---|
| OSIRIS-KALI | OSIRIS-LINUX | HTTP | Génération de journaux Apache |
| OSIRIS-KALI | OSIRIS-LINUX | SSH | Tests d’échecs d’authentification |
| OSIRIS-LINUX | OSIRIS-WAZUH | Agent Wazuh | Envoi des événements |
| OSIRIS-LINUX | OSIRIS-WAZUH | HTTPS | Consultation du dashboard |

## Choix de l’architecture

L’architecture All-in-One est adaptée à cette étape car elle :

- demande moins de ressources qu’un déploiement distribué ;
- simplifie l’installation et le dépannage ;
- suffit pour un petit laboratoire ;
- permet de vérifier les premiers cas de détection.

Elle ne fournit toutefois ni haute disponibilité, ni séparation des rôles, ni montée en charge importante. Ces besoins pourront être étudiés dans une version ultérieure.