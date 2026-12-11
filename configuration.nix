{ config, pkgs, ... }:

{

  imports =
    [ ./hardware-configuration.nix
      ./nvidia.nix
      ./dwm.nix
      ./lightdm.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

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
  # Read by scripts/gui-logs.sh
  services.xserver.logFile = "/var/log/X.0.log";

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
	    (brave.override { commandLineArgs = "--force-dark-mode --load-extension=${./brave/sites},${./brave/theme}"; })
	    steam
	    signal-desktop
	    zed-editor
	    bluetui
	    dmenu-bluetooth
	    thunar
	    feh
	    lxqt.screengrab
	    pavucontrol
	    rustup
	    yt-dlp
	    mpv
	    yazi
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Compressed swap in RAM, used before the disk swap. Idle pages
  # (background tabs, etc.) shrink to about a third of their size.
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
  boot.kernel.sysctl."vm.swappiness" = 180;

  # Turn off Brave's built-in extras
  environment.etc."brave/policies/managed/slim.json".text = builtins.toJSON {
    BraveRewardsDisabled = true;
    BraveWalletDisabled = true;
    BraveVPNDisabled = true;
    BraveAIChatEnabled = false;
    TorDisabled = true;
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

  system.stateVersion = "26.05";

}
