# Dotfiles

A collection of some config files for my setup on NixOS.

The system is defined as a flake (`flake.nix`), with Home Manager (`home.nix`)
managing user config. OXWM is configured in Nix in `oxwm.nix`.

## Building the system

From the root of this repo:

```sh
sudo nixos-rebuild switch --flake .#nixos --impure
```

`--impure` is needed because the machine-specific `/etc/nixos/hardware-configuration.nix`
(disks, LUKS, swap) is imported from outside the repo. On a fresh install, the
installer generates it; add the encrypted swap LUKS line to it if needed.

- New files must be `git add`-ed before building, flakes only see tracked files.
- Update all inputs (nixpkgs, Home Manager, oxwm) with `nix flake update`, then rebuild and commit `flake.lock`.
- First build on a machine without flakes enabled yet:
  `sudo NIX_CONFIG="experimental-features = nix-command flakes" nixos-rebuild switch --flake .#nixos --impure`

## Further reading

- Nix flakes: https://wiki.nixos.org/wiki/Flakes
