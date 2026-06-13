# Tests de détection

## 1. Vérifier l’agent Linux

Dans le dashboard Wazuh :

```text
Agents management > Summary
```

Résultat attendu :

```text
Nom : osiris-linux
Groupe : default
Statut : active
```

Capture prévue :
```text
screenshots/01-agent-linux-actif.png
```

## 2. Tester les échecs d’authentification SSH

Depuis OSIRIS-KALI, tenter plusieurs connexions avec un utilisateur inexistant ou un mot de passe volontairement incorrect :

```bash
ssh utilisateur-test@192.168.200.129
```

Répéter plusieurs fois le test, puis consulter :

```text
Threat Hunting > Dashboard
Threat Hunting > Events
```

Résultats déjà observés :

```text
6 Authentication failures
```

Catégories associées :

- Authentication failure ;
- Password Guessing ;
- SSH ;
- Brute Force.

Captures prévues :

```text
screenshots/02-alertes-ssh-dashboard.png
screenshots/03-alerte-ssh-detail.png
```

## 3. Tester le File Integrity Monitoring

Sur OSIRIS-LINUX, exécuter :

```bash
./scripts/test-fim.sh
```

Le script réalise successivement :

1. la création du dossier surveillé ;
2. la création d’un fichier ;
3. la modification de ce fichier ;
4. la création d’un fichier temporaire ;
5. la suppression du fichier temporaire.

Commandes équivalentes :

```bash
mkdir -p ~/osiris_fim
echo "version initiale" > ~/osiris_fim/test.txt
echo "modification suspecte" >> ~/osiris_fim/test.txt
echo "nouveau fichier" > ~/osiris_fim/secret.txt
rm ~/osiris_fim/secret.txt
```

Résultat attendu : événements de création, modification et suppression visibles dans Wazuh.

Capture prévue :

```text
screenshots/04-alerte-fim.png
```

## 4. Générer des journaux Apache

Depuis OSIRIS-KALI :

```bash
./scripts/generate-apache-logs.sh
```

Le script cible par défaut :

```text
http://192.168.200.129
```

Chemins testés :

```text
/
/admin
/test.php
```

Vérifier les journaux sur OSIRIS-LINUX :

```bash
sudo tail -n 20 /var/log/apache2/access.log
sudo tail -n 20 /var/log/apache2/error.log
```

Capture prévue :

```text
screenshots/05-logs-apache.png
```

## Interprétation

Wazuh distingue la **collecte** de la **détection** :

- une requête HTTP génère normalement une ligne dans `access.log` ;
- l’agent peut transmettre cette ligne au serveur ;
- une alerte n’est créée que si la ligne correspond à une règle Wazuh.

L’absence d’alerte pour une requête HTTP normale ne signifie donc pas nécessairement que la collecte a échoué.