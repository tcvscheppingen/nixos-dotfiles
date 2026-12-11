{ config, pkgs, ... }:

{

  imports =
    [ # Generated per machine, see "Installing on a fresh machine" in the README
      ./hardware-configuration.nix
      ./nvidia.nix
      # dwm from DARBS, as a second session next to oxwm
      ./dwm.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Home Manager itself is imported in flake.nix
  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.thymen = import ./home.nix;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 21d";
  };

  nix.extraOptions = ''
    min-free = ${toString (200 * 1024 * 1024)}
    max-free = ${toString (1024 * 1024 * 1024)}
  '';

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos";
  networking.wireless.enable = true;

  networking.networkmanager.enable = true;

  services.terraria.openFirewall = true;

  time.timeZone = "Europe/Amsterdam";

  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "nl_NL.UTF-8";
    LC_IDENTIFICATION = "nl_NL.UTF-8";
    LC_MEASUREMENT = "nl_NL.UTF-8";
    LC_MONETARY = "nl_NL.UTF-8";
    LC_NAME = "nl_NL.UTF-8";
    LC_NUMERIC = "nl_NL.UTF-8";
    LC_PAPER = "nl_NL.UTF-8";
    LC_TELEPHONE = "nl_NL.UTF-8";
    LC_TIME = "nl_NL.UTF-8";
  };

  services.xserver.enable = true;
  # NixOS discards Xorg's log by default; scripts/gui-logs.sh reads this one.
  services.xserver.logFile = "/var/log/X.0.log";
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.windowManager.oxwm.enable = true;

  services.blueman.enable = true;
  hardware.bluetooth.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };

  console.keyMap = "us-acentos";

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users."thymen" = {
    isNormalUser = true;
    description = "Thymen van Scheppingen";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
	    brave
	    steam
	    signal-desktop
	    alacritty
	    zed-editor
	    blueman
	    thunar
	    feh
	    lxqt.screengrab
	    pavucontrol
	    fastfetch
	    rustup
	    yt-dlp
	    mpv
	    yazi
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
     vim
     wget
     gnumake
     rust-analyzer
     rustfmt
     cargo
     rustc
     stdenv.cc
	   clang-tools
	   ueberzugpp
   ];

  programs.git.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # The release this machine was installed with, not the one it runs.
  # Don't bump it on upgrades.
  system.stateVersion = "26.05";

}
