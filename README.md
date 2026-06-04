# OSIRISSentinel

![Statut](https://img.shields.io/badge/statut-en%20développement-blue)
![Type](https://img.shields.io/badge/type-SIEM%20%2F%20XDR-purple)
![Contexte](https://img.shields.io/badge/contexte-projet%20académique-orange)
![Open Source](https://img.shields.io/badge/open--source-oui-green)

**OSIRISSentinel** est un projet académique réalisé en groupe autour du déploiement d’une plateforme **SIEM/XDR open-source**.

L’objectif du projet est de concevoir une architecture capable de centraliser les logs, surveiller une infrastructure hétérogène, détecter des événements de sécurité et faciliter la réponse aux incidents.

## Présentation

Le projet s’inscrit dans une étude progressive du déploiement d’une solution SIEM/XDR open-source.

Il vise à analyser, comparer et mettre en place une architecture adaptée aux besoins de supervision, de détection et de sécurité d’une infrastructure informatique.

## Objectifs du projet

- Centraliser la collecte des logs
- Superviser plusieurs types de systèmes
- Détecter des événements de sécurité
- Mettre en place des tableaux de bord de surveillance
- Créer des règles de détection et de corrélation
- Améliorer la visibilité sur l’infrastructure
- Étudier les contraintes de conformité et de sécurité

## Infrastructure surveillée

La plateforme est pensée pour intégrer plusieurs sources de données, notamment :

- postes Windows
- serveurs Linux
- serveur web
- pare-feu
- switch réseau
- services cloud
- systèmes d’identité et d’accès

## Approche de déploiement

Le projet suit une approche progressive en trois niveaux :

### 1. Déploiement minimal

Architecture simple avec une plateforme SIEM/XDR centralisée sur une seule machine.

### 2. Déploiement intermédiaire

Architecture multi-nœuds avec séparation des rôles :

- traitement des événements
- stockage et indexation
- visualisation et tableaux de bord

### 3. Déploiement avancé

Architecture plus scalable avec conteneurisation, haute disponibilité et intégration de fonctionnalités avancées.

## Fonctionnalités étudiées

- collecte centralisée des logs
- détection d’attaques par force brute
- surveillance de l’intégrité des fichiers
- détection de processus suspects
- alertes et notifications
- gestion de la rétention des logs
- intégration de threat intelligence
- mapping avec MITRE ATT&CK
- automatisation de réponses aux incidents

## Conformité et bonnes pratiques

Le projet prend en compte plusieurs référentiels et exigences de sécurité :

- RGPD
- ISO/IEC 27001
- HIPAA
- PCI DSS

## Technologies

Les technologies exactes seront sélectionnées après analyse des solutions SIEM/XDR open-source disponibles.

Exemples de technologies possibles :

- Wazuh
- Elastic Stack
- OpenSearch
- Suricata
- Zeek
- Docker
- Kubernetes

## Statut du projet

Projet en cours de réalisation dans un cadre scolaire.

## Équipe

Projet réalisé en groupe dans le cadre d’un travail académique à l’EFREI.