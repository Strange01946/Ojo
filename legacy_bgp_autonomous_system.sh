#!/usr/bin/env bash
set -euo pipefail

echo "=== [Lab 02] Legacy Networks: Two-AS Routing Simulation ==="
sudo mn -c >/dev/null 2>&1 || true

sudo mn --topo single,2 --link tc,bw=10 --test pingall

echo "=== Checking Local Routing Table & BGP Port (TCP 179) ==="
ip route show
ss -tulnp | grep -E "179|bgp" || echo "No BGP daemon listening on TCP 179 (normal without FRR)."

if command -v vtysh >/dev/null 2>&1; then
  echo "=== FRR BGP Summary ==="
  sudo vtysh -c "show ip bgp summary" || true
else
  echo "FRRouting (vtysh) not installed; install with 'sudo apt install -y frr' if needed."
fi
