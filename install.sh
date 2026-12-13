#!/bin/bash
set -euo pipefail
set -x

apt-get update
apt -y install arp-scan sqlite3 librsvg2-bin curl jq python3 python3-venv python3-dev

python3 -m venv .venv
source .venv/bin/activate
pip3 install sqlite-utils adafruit-circuitpython-epd pillow

cp units/* /etc/systemd/system/
systemctl daemon-reload
find units -type f -printf '%f\0' | xargs -0 systemctl enable
find units -type f -printf '%f\0' | xargs -0 systemctl start
