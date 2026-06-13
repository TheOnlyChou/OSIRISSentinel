#!/usr/bin/env bash

set -euo pipefail

TARGET="${1:-http://192.168.200.129}"
REPETITIONS="${2:-3}"
PATHS=("/" "/admin" "/test.php")

if ! command -v curl >/dev/null 2>&1; then
    echo "Erreur : curl n'est pas installé." >&2
    exit 1
fi

if ! [[ "$REPETITIONS" =~ ^[1-9][0-9]*$ ]]; then
    echo "Erreur : le nombre de répétitions doit être un entier positif." >&2
    exit 1
fi

TARGET="${TARGET%/}"

echo "[+] Cible : $TARGET"
echo "[+] Répétitions : $REPETITIONS"

for ((round = 1; round <= REPETITIONS; round++)); do
    echo "[+] Série $round/$REPETITIONS"

        for path in "${PATHS[@]}"; do
        url="${TARGET}${path}"
        status="$(curl \
        --silent \
        --show-error \
        --output /dev/null \
        --write-out '%{http_code}' \
        --max-time 10 \
        "$url" || true)"

        echo "    $url -> HTTP ${status:-échec}"
    done
done

echo "[+] Génération de journaux terminée."
echo "[i] Vérifier /var/log/apache2/access.log sur OSIRIS-LINUX."