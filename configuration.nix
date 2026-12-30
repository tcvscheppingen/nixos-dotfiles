{ config, pkgs, ... }:

{

  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix
    ./dwm.nix
    ./lightdm.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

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

  services.minecraft-server = {
    enable = true;
    eula = true;
    openFirewall = true; # Opens the port the server is running on (by default 25565 but in this case 43000)
    declarative = true;
    serverProperties = {
      server-port = 43000;
      difficulty = 3;
      gamemode = 1;
      max-players = 5;
      motd = "NixOS Minecraft server!";
      allow-cheats = true;
    };
    jvmOpts = "-Xms2048M -Xmx2048M";
  };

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
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      prismlauncher
      zathura
      brave
      qutebrowser
      steam
      signal-desktop
      zed-editor
      bluetui
      thunar
      feh
      pavucontrol
      mpv
      yazi
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    libertinus
    font-awesome
  ];
  # The aliases from LARBS's fonts.conf
  fonts.fontconfig.defaultFonts = {
    monospace = [
      "Noto Sans Mono"
      "Libertinus Mono"
    ];
    sansSerif = [ "Libertinus Sans" ];
    serif = [ "Libertinus Serif" ];
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
  boot.kernel.sysctl."vm.swappiness" = 180;

  environment.etc."brave/policies/managed/slim.json".text = builtins.toJSON {
    BraveRewardsDisabled = true;
    BraveWalletDisabled = true;
    BraveVPNDisabled = true;
    BraveAIChatEnabled = false;
    TorDisabled = true;
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    ripgrep
    nodejs_22
    wget
    neovim
    gnumake
    rust-analyzer
    rustfmt
    cargo
    rustc
    stdenv.cc
    clang-tools
    yt-dlp
    nil
    rustup
    astro-language-server
    typescript
    nixfmt
    ueberzugpp
  ];

  programs.git.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  system.stateVersion = "26.05";

}
