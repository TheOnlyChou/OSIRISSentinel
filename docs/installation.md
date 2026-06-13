# Installation et configuration

Ce document résume l’installation réellement utilisée dans le laboratoire. Il ne remplace pas la documentation officielle de Wazuh.

## 1. Préparer OSIRIS-WAZUH

Configuration utilisée :

Link : https://ubuntu.com/download/server

```text
Ubuntu Server 26.04 LTS 
4 vCPU
8 Go de RAM
80 Go de disque
Réseau VMware NAT
```

Mettre le système à jour :

```bash
sudo apt update
sudo apt upgrade -y
```

Installer Wazuh en mode All-in-One :

```bash
curl -sO https://packages.wazuh.com/4.14/wazuh-install.sh
sudo bash ./wazuh-install.sh -a
```

À la fin de l’installation, conserver les identifiants affichés dans un emplacement sécurisé. Ils ne doivent pas être ajoutés au dépôt Git.

Accéder au dashboard :

```text
https://192.168.200.133
```

Le navigateur peut afficher un avertissement lié au certificat autosigné du laboratoire.

## 2. Préparer OSIRIS-LINUX

Installer les services utilisés pour les tests :

Link : https://ubuntu.com/download/desktop

```bash
sudo apt update
sudo apt install -y openssh-server apache2 curl
sudo systemctl enable --now ssh
sudo systemctl enable --now apache2
```

Vérifier leur état :

```bash
sudo systemctl status ssh --no-pager
sudo systemctl status apache2 --no-pager
```

L’agent Wazuh est installé avec la commande proposée par le dashboard pour une machine Linux. Les paramètres utilisés sont :

```text
Manager : 192.168.200.133
Nom de l’agent : osiris-linux
Groupe : default
```

Vérifier l’agent :

```bash
sudo systemctl status wazuh-agent --no-pager
```

## 3. Configurer le File Integrity Monitoring

Créer le dossier surveillé :

```bash
mkdir -p /home/username/osiris_fim
```

Modifier la configuration de l’agent :

```bash
sudo nano /var/ossec/etc/ossec.conf
```

Ajouter la ligne suivante dans la section `<syscheck>` existante :

```xml
<directories realtime="yes">/home/username/osiris_fim</directories>
```

Valider la syntaxe XML :

```bash
sudo apt install -y libxml2-utils
sudo xmllint --noout /var/ossec/etc/ossec.conf
```

Redémarrer l’agent :

```bash
sudo systemctl restart wazuh-agent
sudo systemctl status wazuh-agent --no-pager
```

## 4. Vérifier la collecte Apache

Les blocs suivants sont présents dans la configuration de l’agent :

```xml
<localfile>
  <log_format>apache</log_format>
  <location>/var/log/apache2/error.log</location>
</localfile>

<localfile>
  <log_format>apache</log_format>
  <location>/var/log/apache2/access.log</location>
</localfile>
```

Vérifier localement les journaux :

```bash
sudo tail -n 20 /var/log/apache2/access.log
sudo tail -n 20 /var/log/apache2/error.log
```

Après une modification de `ossec.conf`, valider le XML puis redémarrer l’agent.

## 5. Vérifications finales

Sur OSIRIS-LINUX :

```bash
hostname -I
systemctl is-active ssh
systemctl is-active apache2
systemctl is-active wazuh-agent
```

Dans le dashboard Wazuh, vérifier que `osiris-linux` possède le statut `active`.

> Les IP du réseau NAT sont attribuées par DHCP. Après un redémarrage, vérifier qu’elles correspondent encore à celles indiquées dans la documentation et les scripts.