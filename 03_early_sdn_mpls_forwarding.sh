#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 03] Early SDN: MPLS Kernel Modules & Routes ==="
sudo modprobe mpls_router mpls_iptunnel 2>/dev/null || true
lsmod | grep -E "mpls" || echo "MPLS kernel modules not present in this kernel."
ip -M route show 2>/dev/null || echo "No MPLS routes configured."

echo "=== [Lab 03] Mininet Semi-Static Forwarding Path Topology ==="
sudo mn -c >/dev/null 2>&1 || true
sudo mn --topo linear,3 --test pingall

# Example MPLS label forwarding commands (adjust interface/label/IP to your setup):
# sudo sysctl -w net.mpls.conf.eth1.input=1
# sudo sysctl -w net.mpls.platform_labels=1048575
# sudo ip -M route add 100 via 192.168.1.2 dev eth1
# sudo ip route add 10.10.2.0/24 encap mpls 100 via 192.168.1.2 dev eth1
