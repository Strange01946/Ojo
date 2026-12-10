#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 06] OpenFlow Switch & Protocol Inspection ==="
sudo mn -c >/dev/null 2>&1 || true

sudo mn --topo single,2 --switch ovsbr --mac --test pingall

echo "=== [Lab 06] OVS Bridge & Interface Inspection ==="
sudo ovs-vsctl show
sudo ovs-vsctl list-br || true
