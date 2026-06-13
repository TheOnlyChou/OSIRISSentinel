#!/usr/bin/env bash

set -euo pipefail

FIM_DIR="${1:-$HOME/osiris_fim}"
MAIN_FILE="$FIM_DIR/test.txt"
TEMP_FILE="$FIM_DIR/secret.txt"

echo "[+] Dossier FIM : $FIM_DIR"
mkdir -p "$FIM_DIR"

echo "[+] Création de $MAIN_FILE"
printf 'version initiale - %s\n' "$(date --iso-8601=seconds)" > "$MAIN_FILE"
sleep 2

echo "[+] Modification de $MAIN_FILE"
printf 'modification suspecte - %s\n' "$(date --iso-8601=seconds)" >> "$MAIN_FILE"
sleep 2

echo "[+] Création de $TEMP_FILE"
printf 'nouveau fichier - %s\n' "$(date --iso-8601=seconds)" > "$TEMP_FILE"
sleep 2

echo "[+] Suppression de $TEMP_FILE"
rm -f "$TEMP_FILE"
sleep 2

echo "[+] Test terminé."
echo "[i] Vérifier les événements FIM dans le dashboard Wazuh."