#!/usr/bin/env bash
set -e

echo "=== [Lab 01] Checking Mininet & System ==="
mn --version
sudo mn -c
sudo mn --topo single,3 --test pingall

echo "=== CloudLab CLI Check (requires CloudLab account/XML) ==="
# cloudlab-cli --help 2>/dev/null || echo "CloudLab CLI not installed on local VM (run on CloudLab node)."
