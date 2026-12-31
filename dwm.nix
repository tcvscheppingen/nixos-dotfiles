{ pkgs, ... }:

let
  src = ./suckless;
  freetypeInc = "FREETYPEINC=${pkgs.freetype.dev}/include/freetype2";

  dwm = pkgs.dwm.overrideAttrs (old: {
    src = src + "/dwm";
    preBuild = "make clean\n" + (old.preBuild or "");
    buildInputs = old.buildInputs ++ [ pkgs.libxcb ]; # swallow patch
    makeFlags = (old.makeFlags or [ ]) ++ [ freetypeInc ];
  });
  st = pkgs.st.overrideAttrs (old: {
    src = src + "/st";
    preBuild = "make clean\n" + (old.preBuild or "");
    buildInputs = old.buildInputs ++ [ pkgs.harfbuzz ]; # ligatures patch
  });
  dmenu = pkgs.dmenu.overrideAttrs (old: {
    src = src + "/dmenu";
    preBuild = "make clean\n" + (old.preBuild or "");
    makeFlags = (old.makeFlags or [ ]) ++ [ freetypeInc ];
  });
  dwmblocks = pkgs.dwmblocks.overrideAttrs (old: {
    src = src + "/dwmblocks";
    preBuild = "make clean\n" + (old.preBuild or "");
    postPatch = "";
  });
  slock = pkgs.slock.overrideAttrs (old: {
    src = src + "/slock";
    preBuild = "make clean\n" + (old.preBuild or "");
    # programs.slock adds the setuid wrapper, and NixOS has no "nobody" group
    postPatch = ''
      sed -i '/chmod u+s/d' Makefile
      sed -i 's/group = "nobody"/group = "nogroup"/' config.h
    '';
  });

  scripts = pkgs.runCommand "dwm-scripts" { } ''
    mkdir -p $out/bin
    find ${src + "/bin"} -type f -exec cp {} $out/bin/ \;
    chmod +x $out/bin/*
  '';
in
{
  services.xserver.windowManager.session = [
    {
      name = "dwm";
      start = ''
        xsetroot -cursor_name left_ptr
        mkdir -p "$HOME/.local/share"
        ln -sf ${./Wallpapers/thiemeyer_road_to_samarkand.jpg} "$HOME/.local/share/bg"
        setbg
        dwmblocks &
        # "renew dwm" in sysact exits with 129: restart dwm, keeping the windows
        while :; do
          ${dwm}/bin/dwm
          [ $? -eq 129 ] || break
        done &
        waitPID=$!
      '';
    }
  ];

  programs.slock = {
    enable = true;
    package = slock;
  };

  fonts.packages = [ pkgs.noto-fonts-color-emoji ];

  environment.systemPackages = [
    dwm
    st
    dmenu
    dwmblocks
    scripts
  ]
  ++ (with pkgs; [
    wireplumber
    pulseaudio
    playerctl
    brightnessctl
    maim
    xsetroot
    xset
    xrandr
    psmisc
    bc
    file
    libnotify
    xwallpaper
    xdotool
    xclip
    slop
    ffmpeg
    pulsemixer
    htop
    calcurse
  ]);
}
