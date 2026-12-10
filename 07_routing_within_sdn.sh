#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 07] Routing Within an SDN Network ==="
sudo mn -c >/dev/null 2>&1 || true

sudo mn --custom sdn_route_topo.py --topo sdn_route --switch ovsbr --test pingall

echo "=== [Lab 07] Host & Link Route Inspection ==="
ip route show
