# dwm, st, dmenu, dwmblocks and slock from DARBS, built from ./suckless,
# plus the scripts the dwm keybinds call (./suckless/bin).
# dwm shows up as a second session in LightDM next to oxwm.
# Edit a config.h in ./suckless and rebuild (nrs) to apply it.
{ pkgs, ... }:

let
  src = ./suckless;
  freetypeInc = "FREETYPEINC=${pkgs.freetype.dev}/include/freetype2";

  # nixpkgs' own builds, pointed at our sources. `make clean` drops any
  # objects that were built outside Nix.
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

  # sysact, maimpick, dmenurecord, displayselect, what they call and the
  # dwmblocks blocks (sb-*), all in one bin directory on the PATH.
  scripts = pkgs.runCommand "dwm-scripts" { } ''
    mkdir -p $out/bin
    find ${src + "/bin"} -type f -exec cp {} $out/bin/ \;
    chmod +x $out/bin/*
  '';
in
{
  services.xserver.windowManager.session = [{
    name = "dwm";
    # Like DARBS' xinitrc, without what this config already starts
    # (picom, wallpaper). sysact's "renew dwm" ends dwm with SIGHUP
    # (exit status 129): start it again so a new build loads and the
    # windows stay open.
    start = ''
      xsetroot -cursor_name left_ptr
      dwmblocks &
      blueman-applet &
      while :; do
        ${dwm}/bin/dwm
        [ $? -eq 129 ] || break
      done &
      waitPID=$!
    '';
  }];

  # slock needs the setuid wrapper this sets up
  programs.slock = { enable = true; package = slock; };

  # dwm, dmenu and st fall back to this font for the emoji in sysact and the bar
  fonts.packages = [ pkgs.noto-fonts-color-emoji ];

  environment.systemPackages = [ dwm st dmenu dwmblocks scripts ] ++ (with pkgs; [
    # keybinds
    wireplumber pulseaudio playerctl brightnessctl maim
    # scripts and bar blocks
    xsetroot xset xrandr psmisc bc file libnotify xwallpaper
    xdotool xclip slop ffmpeg pulsemixer htop
  ]);
}
