#!/usr/bin/env bash
# Collects logs for when the graphical session won't start.
# Run it from a text login (Ctrl+Alt+F2), then share the output file.
out="${1:-$HOME/gui-logs.txt}"

{
  echo "== version";         nixos-version; uname -r
  echo "== kernel modules";  lsmod | grep -E 'nvidia|i915'
  echo "== display-manager"; systemctl status display-manager --no-pager
  journalctl -b -u display-manager --no-pager | tail -60
  echo "== lightdm";         sudo tail -60 /var/log/lightdm/*.log
  echo "== errors";          journalctl -b -p err --no-pager | tail -60
} > "$out" 2>&1

echo "Logs written to $out"
