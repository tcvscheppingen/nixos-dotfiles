# NixOS Config

![dwm with qutebrowser, fastfetch and Helix](screenshot.png)

My NixOS setup. The configuration makes use of `configuration.nix`, Home Manager and Flakes.

## Rebuilding

Use the following command from the cloned repo directory to rebuild the config:

```sh
sudo nixos-rebuild switch --flake .#nixos
```

There is an alias for this command called `nrs`.  
You can also use the following to rebuild the config and apply at the next boot:

```sh
sudo nixos-rebuild boot --flake .#nixos
```

Or use the `nrb` alias. Check `home.nix` for additional aliases. Aliases assume the repo is cloned in `~/Projects/`.  
Edit the aliases to match the location of the repo if you cloned it in a different directory.


## Installing on a fresh machine

1. Install NixOS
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
   **Don't skip this step: the build works fine with old UUIDs, but the system won't boot.**
4. Replace the username and hostname with your own username and hostname in `home.nix` and `configuration.nix`.
5. Flakes aren't enabled yet, so turn them on for the first build:
   ```sh
   sudo NIX_CONFIG="experimental-features = nix-command flakes" nixos-rebuild boot --flake .#nixos
   ```
6. Copy the wallpaper so NixOS sets it as the wallpaper:
   ```sh
   cp ./Wallpapers/View_from_Kersal_Moor.jpg ~/.background-image
   ```
7. Commit the new hardware config, reboot and log in to dwm.

## Graphics card

The configuration has enabled the NVIDIA open drivers by default. It creates two boot entries for each Nix generation: one with the driver and one without.  
If you have a pre-turing generation card (RTX 20xx or GTX 16xx) set `open = true;` to `open = false;` in `nvidia.nix`.  
If you don't have an NVIDIA graphics card, you can drop the import from `configuration.nix`

## Themes

This config contains multiple themes:
- Nord, this is the default.
- Miffy, this is more of a joke than a serious theme
- Gruvbox

Each theme has their own git branch.  
Use `git checkout <theme name>`, rebuild with `nrs` then log in to DWM again to switch the theme.  
Don't forget to copy the wallpaper to `~/.background-image`  
>The default Nord theme is in the `main` branch.
>Use the branch switcher on the top of the page to change the preview screenshot in this README.
