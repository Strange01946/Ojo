#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 10] ECMP Multi-Path Topology in SDN ==="
sudo mn -c >/dev/null 2>&1 || true

sudo mn --custom ecmp_topo.py --topo ecmp_sdn --switch ovsbr --test pingall
