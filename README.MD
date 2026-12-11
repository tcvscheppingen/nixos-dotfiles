# NixOS Config

![dwm with qutebrowser, fastfetch and Helix in the aurora colours](screenshot.png)

My NixOS setup. The system is a flake (`flake.nix`) that pulls in `configuration.nix`,
and Home Manager takes care of my user config in `home.nix`.
dwm, st, dmenu, dwmblocks and slock (from DARBS) are built from `suckless/` by `dwm.nix`,
together with the scripts their keybinds run (`suckless/bin`).
The login screen (also the lock screen) is themed in `lightdm.nix`.
Brave loads two extensions from `brave/`: `theme` colours Brave itself, and `sites` restyles every website.
Web apps that colour their own controls (WhatsApp, Tuta) only get the font and corners; Alt+Shift+D switches
the current site between the full theme, that light one and off. qutebrowser (`qutebrowser.nix`) uses the same site theme; `,a` turns it off and on, and `:adblock-update` (once after the first rebuild) fetches the block lists.
Graphics driver notes are in [NVIDIA.md](NVIDIA.md).

## Rebuilding

From the repo (or just run `nrs`, which points at `~/Projects/dotfiles`):

```sh
sudo nixos-rebuild switch --flake .#nixos
```

Flakes only see files git knows about, so `git add` new files before building.
To update nixpkgs and Home Manager, run `nix flake update`, rebuild and commit `flake.lock`.
A GitHub Action also does this every Saturday and opens a PR; merge it, pull and run `nrs`.

## Installing on a fresh machine

1. Install NixOS with the graphical installer. Use `thymen` as the username, `nixos` as
   the hostname and pick "No desktop".
2. Grab git and clone the repo:
   ```sh
   nix-shell -p git
   git clone https://github.com/tcvscheppingen/nixos-dotfiles ~/Projects/dotfiles
   cd ~/Projects/dotfiles
   ```
3. The disk UUIDs change with every install, so swap in the new hardware config:
   ```sh
   cp /etc/nixos/hardware-configuration.nix .
   grep luks /etc/nixos/configuration.nix
   ```
   The installer puts the encrypted swap line in its own `configuration.nix`. Paste the
   line from the `grep` back into `hardware-configuration.nix`, where the old one was.
   Don't skip this step: the build works fine with old UUIDs, but the system won't boot.
4. Flakes aren't enabled yet, so turn them on for the first build:
   ```sh
   sudo NIX_CONFIG="experimental-features = nix-command flakes" nixos-rebuild switch --flake .#nixos
   ```
5. Commit the new hardware config, reboot and log in to dwm.

No NVIDIA card in the new machine? Drop `./nvidia.nix` from the imports in `configuration.nix`.

## When the desktop won't start

Switch to a text login with Ctrl+Alt+F2, log in and run:

```sh
~/Projects/dotfiles/scripts/gui-logs.sh
```

It writes everything useful to `~/gui-logs.txt`. Then reboot, pick the previous generation in the boot menu and have a look at the file.

## Further reading

- Nix flakes: https://wiki.nixos.org/wiki/Flakes
