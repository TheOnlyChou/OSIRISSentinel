# Dépannage

## L’agent apparaît comme disconnected ou never connected

Sur OSIRIS-LINUX :

```bash
sudo systemctl status wazuh-agent --no-pager
sudo journalctl -u wazuh-agent -n 50 --no-pager
```

Vérifier la connectivité vers le serveur :

```bash
ping -c 4 192.168.200.133
```

Vérifier également l’adresse du manager dans :

```text
/var/ossec/etc/ossec.conf
```

Puis redémarrer l’agent :

```bash
sudo systemctl restart wazuh-agent
```

## L’agent ne redémarre plus après une modification XML

Valider le fichier :

```bash
sudo xmllint --noout /var/ossec/etc/ossec.conf
```

Erreur rencontrée dans le projet :

```xml
<directories realtime="yes">/home/username/osiris_fim<directories/>
```

Version correcte :

```xml
<directories realtime="yes">/home/username/osiris_fim</directories>
```

Consulter ensuite les journaux du service :

```bash
sudo journalctl -u wazuh-agent -n 50 --no-pager
```

## Aucun événement FIM n’apparaît

Vérifier :

```bash
grep -n "osiris_fim" /var/ossec/etc/ossec.conf
sudo systemctl is-active wazuh-agent
ls -ld /home/username/osiris_fim
```

La ligne doit se trouver dans la section `<syscheck>` et utiliser une balise XML correctement fermée.

Relancer un test après le redémarrage de l’agent :

```bash
echo "test $(date)" >> /home/username/osiris_fim/test.txt
```

## Les requêtes Apache ne produisent pas d’alerte

Vérifier d’abord que le serveur web reçoit bien les requêtes :

```bash
sudo tail -f /var/log/apache2/access.log
```

Depuis Kali :

```bash
curl http://192.168.200.129
```

Si une nouvelle ligne apparaît, Apache journalise correctement la requête. Une requête normale peut être collectée sans déclencher d’alerte, car aucune règle de sécurité ne lui correspond forcément.

## Le dashboard n’est pas accessible

Depuis OSIRIS-LINUX :

```bash
ping -c 4 192.168.200.133
curl -k -I https://192.168.200.133
```

Sur OSIRIS-WAZUH :

```bash
sudo systemctl status wazuh-manager --no-pager
sudo systemctl status wazuh-indexer --no-pager
sudo systemctl status wazuh-dashboard --no-pager
```

Vérifier également l’adresse IP :

```bash
hostname -I
```

## Une adresse IP a changé

Le réseau VMware NAT utilise DHCP. Vérifier les adresses sur chaque VM :

```bash
hostname -I
```

Mettre ensuite à jour :

- l’URL du dashboard ;
- la cible du script Apache ;
- l’adresse du manager dans la configuration de l’agent si celle du serveur a changé ;
- la documentation et les commandes de test.

Pour obtenir un laboratoire plus stable, une réservation DHCP VMware ou des adresses statiques pourra être configurée ultérieurement.