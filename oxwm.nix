# OXWM configuration, generated into ~/.config/oxwm/config.lua by the
# programs.oxwm Home Manager module (from the oxwm flake, see flake.nix).
# Options: https://github.com/tonybanters/oxwm/blob/master/hm.nix
{ ... }:

let
  # Nord colour palette (hex without '#', as the module expects)
  colors = {
    fg = "D8DEE9";         # Snow Storm
    red = "BF616A";        # Aurora red
    bg = "2E3440";         # Polar Night
    cyan = "88C0D0";       # Frost cyan
    green = "A3BE8C";      # Aurora green
    lavender = "B48EAD";   # Aurora purple
    light_blue = "81A1C1"; # Frost blue
    grey = "4C566A";       # Polar Night
    blue = "5E81AC";       # Frost blue
    purple = "B48EAD";     # Aurora purple
  };

  modkey = "Mod4";

  separator = {
    kind = "static";
    text = "│";
    interval = 999999999;
    color = colors.lavender;
    underline = false;
  };

  # Mod+N, Mod+Shift+N, Mod+Ctrl+N, Mod+Ctrl+Shift+N for tags 1-9
  tagBinds = builtins.concatLists (builtins.genList (i:
    let key = toString (i + 1); idx = toString i; in [
      { mods = [ modkey ];                       inherit key; action = "oxwm.tag.view(${idx})"; }
      { mods = [ modkey "Shift" ];               inherit key; action = "oxwm.tag.move_to(${idx})"; }
      { mods = [ modkey "Control" ];             inherit key; action = "oxwm.tag.toggleview(${idx})"; }
      { mods = [ modkey "Control" "Shift" ];     inherit key; action = "oxwm.tag.toggletag(${idx})"; }
    ]) 9);

  dmenu = "dmenu_run -fn 'JetBrainsMono Nerd Font:bold:size=10'"
    + " -nb '#${colors.bg}' -nf '#${colors.fg}' -sb '#${colors.blue}' -sf '#${colors.bg}'";
in
{
  programs.oxwm = {
    enable = true;

    settings = {
      terminal = "alacritty";
      inherit modkey;
      tags = [ "1" "2" "3" "4" "5" "6" "7" "8" "9" ];

      layoutSymbol = {
        tiling = "[T]";
        normie = "[F]";
        tabbed = "[=]";
      };

      border = {
        width = 3;
        focusedColor = colors.green;
        unfocusedColor = colors.grey;
      };

      gaps = {
        smart = "enabled";
        inner = [ 15 15 ];
        outer = [ 20 20 ];
      };

      bar = {
        font = "JetBrains Mono Nerd Font:style=Bold:size=10";
        unoccupiedScheme = [ colors.fg colors.bg "444444" ];
        occupiedScheme = [ colors.cyan colors.bg colors.cyan ];
        selectedScheme = [ colors.cyan colors.bg colors.purple ];
        urgentScheme = [ colors.red colors.bg colors.red ];

        blocks = [
          {
            kind = "ram";
            format = "󰍛 {used}/{total} GB";
            interval = 5;
            color = colors.purple;
          }
          separator
          {
            kind = "shell";
            format = " {}";
            command = "uname -r";
            interval = 60;
            color = colors.red;
          }
          separator
          {
            kind = "shell";
            format = "󰕾 {}";
            command = "wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{v = int($2 * 100 + 0.5); print ($3 ~ /MUTED/ ? \\\"muted\\\" : v \\\"%\\\")}'";
            interval = 1;
            color = colors.light_blue;
          }
          separator
          {
            kind = "datetime";
            format = "{}";
            date_format = "%b %d - %H:%M";
            interval = 1;
            color = colors.cyan;
          }
          {
            kind = "battery";
            format = "Bat: {}%";
            charging = "⚡ Bat: {}%";
            discharging = "- Bat: {}%";
            full = "✓ Bat: {}%";
            interval = 30;
            color = colors.green;
          }
        ];
      };

      rules = [
        { match.instance = "gimp"; floating = true; }
      ];

      # NixOS reads the image at ~/.background-image to set the wallpaper
      # You can also use feh to set the wallpaper at launch.
      # use `cp ./mountains.png ~/.background-image` to set the wallpaper using NixOS.
      # autostart = [
        # "feh --bg-scale ~/Pictures/Wallpapers/mountains.png"
      # ];

      binds = [
        { key = "Return"; action = "oxwm.spawn_terminal()"; }
        { key = "D"; action = ''oxwm.spawn({ "sh", "-c", "${dmenu}" })''; }
        { key = "S"; action = ''oxwm.spawn({ "sh", "-c", "maim -s | xclip -selection clipboard -t image/png" })''; }
        { key = "Q"; action = "oxwm.client.kill()"; }
        { key = "W"; action = ''oxwm.spawn("brave")''; }

        { mods = [ modkey "Shift" ]; key = "Slash"; action = "oxwm.show_keybinds()"; }

        # Window state
        { mods = [ modkey "Shift" ]; key = "F"; action = "oxwm.client.toggle_fullscreen()"; }
        { mods = [ modkey "Shift" ]; key = "Space"; action = "oxwm.client.toggle_floating()"; }

        # Layouts
        { key = "F"; action = ''oxwm.layout.set("normie")''; }
        { key = "C"; action = ''oxwm.layout.set("tiling")''; }
        { key = "N"; action = "oxwm.layout.cycle()"; }

        # Master area
        { key = "H"; action = "oxwm.set_master_factor(-30)"; }
        { key = "L"; action = "oxwm.set_master_factor(30)"; }
        { key = "I"; action = "oxwm.inc_num_master(1)"; }
        { key = "P"; action = "oxwm.inc_num_master(-1)"; }

        # Toggles
        { key = "A"; action = "oxwm.toggle_gaps()"; }
        { key = "B"; action = "oxwm.toggle_bar()"; }

        # Window manager
        { mods = [ modkey "Shift" ]; key = "Q"; action = "oxwm.quit()"; }
        { mods = [ modkey "Shift" ]; key = "R"; action = "oxwm.restart()"; }

        # Focus / move in stack
        { key = "J"; action = "oxwm.client.focus_stack(1)"; }
        { key = "K"; action = "oxwm.client.focus_stack(-1)"; }
        { mods = [ modkey "Shift" ]; key = "J"; action = "oxwm.client.move_stack(1)"; }
        { mods = [ modkey "Shift" ]; key = "K"; action = "oxwm.client.move_stack(-1)"; }

        # Monitors
        { key = "Comma"; action = "oxwm.monitor.focus(-1)"; }
        { key = "Period"; action = "oxwm.monitor.focus(1)"; }
        { mods = [ modkey "Shift" ]; key = "Comma"; action = "oxwm.monitor.tag(-1)"; }
        { mods = [ modkey "Shift" ]; key = "Period"; action = "oxwm.monitor.tag(1)"; }

        { mods = [ ]; key = "XF86AudioRaiseVolume"; action = ''oxwm.spawn({ "sh", "-c", "exec /run/current-system/sw/bin/wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+" })''; }
        { mods = [ ]; key = "XF86AudioLowerVolume"; action = ''oxwm.spawn({ "sh", "-c", "exec /run/current-system/sw/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-" })''; }
        { mods = [ ]; key = "XF86AudioMute"; action = ''oxwm.spawn({ "sh", "-c", "exec /run/current-system/sw/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle" })''; }

      ] ++ tagBinds;

      chords = [
        {
          notes = [
            { mods = [ modkey ]; key = "Space"; }
            { mods = [ ]; key = "T"; }
          ];
          action = "oxwm.spawn_terminal()";
        }
      ];

      # Things the module has no options for
      extraConfig = ''
        oxwm.set_floating_position("center")

        -- systray is not a supported block kind in the module.
        -- set_blocks appends to the existing blocks, so only pass the new one.
        oxwm.bar.set_blocks({ oxwm.bar.block.systray({}) })
      '';
    };
  };
}
