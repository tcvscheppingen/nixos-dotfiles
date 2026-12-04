# NVIDIA

This laptop (HP, Intel Iris Xe + NVIDIA Quadro T500 Mobile) uses PRIME offload,
set up in `nvidia.nix`. The Intel GPU runs the screen. The NVIDIA GPU sleeps until
you start something on it:

```sh
nvidia-offload <program>
```

## The pinned driver

The driver is pinned to 595.112.07, the version that shipped with NixOS 26.05.
The 620 driver from 26.11 crashes Xorg on startup (it can't find
`libnvidia-allocator.so.1` and segfaults), so you end up without a desktop.

The T500 is a Turing card and newer drivers support it fine, so this pin is
temporary. While it's in place you don't get NVIDIA's security fixes.

## Trying a newer driver

Every few weeks, check if the newer driver works again:

1. In `nvidia.nix`, swap the `mkDriver { ... }` block for:
   ```nix
   package = config.boot.kernelPackages.nvidiaPackages.stable;
   ```
2. Install it for the next boot only, so the working system stays in the boot menu:
   ```sh
   sudo nixos-rebuild boot --flake .#nixos
   ```
3. Reboot. If you get a desktop, check `nvidia-smi` shows the new version, commit
   and you're done.
4. No desktop? Switch to a text login (Ctrl+Alt+F2), run `scripts/gui-logs.sh`
   if you want to know why, then reboot and pick the previous generation in the
   boot menu. Undo the change with `git checkout nvidia.nix` and rebuild.

It's a known nixpkgs bug, the fix is
[nixpkgs#595555](https://github.com/NixOS/nixpkgs/pull/595555). Once that's merged
and backported to 26.11 (and the weekly update has pulled it in), the newer driver
should work again.

## When a kernel update breaks the build

The config uses the newest kernel, and at some point the old 595 driver won't
compile against it anymore. The rebuild just fails, nothing breaks. If that
happens, move to the long-term kernel in `configuration.nix`:

```nix
boot.kernelPackages = pkgs.linuxPackages;
```

## Handy checks

```sh
nvidia-smi                                       # driver version, is the GPU awake
nvidia-offload glxinfo | grep vendor             # should say NVIDIA (needs mesa-demos)
grep "X Driver" /var/log/X.0.log                 # driver Xorg loaded at startup
```
