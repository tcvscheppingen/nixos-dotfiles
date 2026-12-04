#!/usr/bin/env bash
# Collects logs for when the graphical session won't start.
# Run it from a text login (Ctrl+Alt+F2), then share the output file.
out="${1:-$HOME/gui-logs.txt}"

{
  echo "== version"; nixos-version; uname -r

  echo "== gpus and drivers"
  nix shell nixpkgs#pciutils -c lspci -k | grep -A3 -E 'VGA|3D|Display'

  echo "== kernel modules"; lsmod | grep -E '^(nvidia|i915|xe) '

  # Xorg's own log, see services.xserver.logFile in configuration.nix.
  # (EE) lines are errors, (WW) warnings; the end shows where it stopped.
  echo "== Xorg log"
  sudo cat /var/log/X.0.log

  echo "== display-manager (this boot, without stack traces)"
  journalctl -b -u display-manager --no-pager -o short-monotonic \
    | grep -vE '^\s+(#[0-9]+|Stack trace|Module |ELF |$)' | head -100

  # The X server process is named "X". gdb unwinds through the crash
  # signal handler, which the journal's stack trace stops at.
  echo "== X crash backtrace"
  gdb="$(nix build --no-link --print-out-paths nixpkgs#gdb)/bin/gdb"
  sudo coredumpctl debug --no-pager X --debugger="$gdb" \
    -A "-batch -ex 'thread 1' -ex 'bt 40'" 2>&1 | tail -60
} > "$out" 2>&1

echo "Logs written to $out"
