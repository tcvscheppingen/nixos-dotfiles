{ pkgs, ... }:
{
  services.xserver.displayManager.lightdm = {
    enable = true;
    background = ./Wallpapers/miffy-clay.png;
    greeters.gtk = {
      clock-format = "%a %d %b  %H:%M";
      indicators = [
        "~host"
        "~spacer"
        "~clock"
        "~spacer"
        "~session"
        "~power"
      ];
      extraConfig = ''
        font-name = Libertinus Sans 11
        user-background = false
      '';
    };
  };
}
