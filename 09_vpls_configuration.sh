#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 09] VPLS (L2 Virtual LAN Service) Interface Setup ==="
sudo ip link del vpls100 2>/dev/null || true
sudo ip link add vpls100 type vxlan id 100 local 127.0.0.1 dstport 4789 dev lo
sudo ip link set vpls100 up

ip -d link show vpls100
bridge fdb show dev vpls100 || true

echo "=== [Lab 09] Mininet Multi-Host LAN Reachability ==="
sudo mn -c >/dev/null 2>&1 || true
sudo mn --topo single,3 --test pingall

sudo ip link del vpls100 2>/dev/null || true
