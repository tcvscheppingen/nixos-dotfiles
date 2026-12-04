#!/usr/bin/env bash
# Collects logs for when the graphical session won't start.
# Run it from a text login (Ctrl+Alt+F2), then share the output file.
out="${1:-$HOME/gui-logs.txt}"

{
  echo "== version";        nixos-version; uname -r
  echo "== gpus and drivers"; lspci -k | grep -A3 -E 'VGA|3D|Display'
  echo "== kernel modules"; lsmod | grep -E 'nvidia|i915|xe'

  # NixOS sends the Xorg log to the journal, not to /var/log.
  # Skip stack-trace lines so the actual error messages aren't pushed out.
  echo "== display-manager + Xorg (this boot)"
  journalctl -b -u display-manager --no-pager -o short-monotonic \
    | grep -vE '^\s+(#[0-9]+|Stack trace|$)' | head -300

  echo "== Xorg crash"
  sudo coredumpctl info --no-pager Xorg 2>&1 | grep -vE '^\s+#[0-9]+ .*(pthread|futex|syscall_cancel|cnd_wait|util_queue|thrd|clone3)' | head -120
} > "$out" 2>&1

echo "Logs written to $out"
