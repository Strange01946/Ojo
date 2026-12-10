#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 08] Legacy & SDN Incremental Interconnection ==="
sudo mn -c >/dev/null 2>&1 || true

sudo mn --custom legacy_sdn_topo.py --topo legacy_sdn --switch ovsbr --test pingall

echo "=== [Lab 08] Active Bridges & Interfaces ==="
sudo ovs-vsctl list-br || true
ip -br link show up
