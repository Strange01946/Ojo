#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 04] SDN Network Configuration & OpenFlow Switch Check ==="
sudo mn -c >/dev/null 2>&1 || true

sudo mn --topo linear,3 --switch ovsbr --test pingall

echo "=== [Lab 04] OVS & OpenFlow Service Status ==="
sudo ovs-vsctl --version | head -n 2
sudo ovs-vsctl list-br || true
