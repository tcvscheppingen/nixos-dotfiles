# The DARBS suckless programs, built from ./suckless. Edit a config.h there
# and run nrs to apply it.
{ pkgs, ... }:

let
  src = ./suckless;
  freetypeInc = "FREETYPEINC=${pkgs.freetype.dev}/include/freetype2";

  # `make clean` in case there are object files from a build outside Nix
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
  services.xserver.windowManager.session = [{
    name = "dwm";
    start = ''
      xsetroot -cursor_name left_ptr
      # setbg (also run by displayselect) shows what this links to
      mkdir -p "$HOME/.local/share"
      ln -sf ${./norway-wallpaper.jpg} "$HOME/.local/share/bg"
      setbg
      dwmblocks &
      blueman-applet &
      # "renew dwm" in sysact exits with 129: restart dwm, keeping the windows
      while :; do
        ${dwm}/bin/dwm
        [ $? -eq 129 ] || break
      done &
      waitPID=$!
    '';
  }];

  programs.slock = { enable = true; package = slock; };

  # For the emoji in sysact and the bar
  fonts.packages = [ pkgs.noto-fonts-color-emoji ];

  environment.systemPackages = [ dwm st dmenu dwmblocks scripts ] ++ (with pkgs; [
    # keybinds
    wireplumber pulseaudio playerctl brightnessctl maim
    # scripts and bar blocks
    xsetroot xset xrandr psmisc bc file libnotify xwallpaper
    xdotool xclip slop ffmpeg pulsemixer htop
  ]);
}
