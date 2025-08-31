#!/bin/bash
set -euxo pipefail

echo "[INFO] Personnalisation des interfaces utilisateur (100 % dconf load)"




sudo -u lab dbus-launch bash -c 'dconf load / < /tmp/base-prototype.dconf || { echo "ECHEC INJECTION"; exit 1; }'


