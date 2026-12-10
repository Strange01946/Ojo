#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 05] VXLAN Interface & Traffic Isolation ==="
sudo ip link del vxlan10 2>/dev/null || true
sudo ip link add vxlan10 type vxlan id 10 local 127.0.0.1 dstport 4789 dev lo
sudo ip link set vxlan10 up

ip -d link show vxlan10
bridge fdb show dev vxlan10 || true

echo "=== [Lab 05] Mininet Isolated Topology Check ==="
sudo mn -c >/dev/null 2>&1 || true
sudo mn --topo single,2 --test pingall

sudo ip link del vxlan10 2>/dev/null || true
