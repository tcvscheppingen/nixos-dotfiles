# The LightDM login screen in the aurora colours. It's also the lock screen:
# lockscreen (Mod+Shift+Q -> lock) locks through LightDM.
{ pkgs, ... }:

let
  # Adwaita's dark theme with the palette of st, dwm and Helix on top
  auroraTheme = pkgs.writeTextDir "share/themes/Aurora/gtk-3.0/gtk.css" ''
    @import url("resource:///org/gtk/libgtk/theme/Adwaita/gtk-contained-dark.css");

    * {
      border-radius: 0;
      box-shadow: none;
      text-shadow: none;
      -gtk-icon-shadow: none;
    }

    label, entry, button, menuitem, combobox {
      color: #cbd6ea;
    }

    #panel_window {
      background-color: #0d1b2e;
      border-bottom: 1px solid #1b3454;
    }
    #panel_window menubar {
      background: transparent;
      border: none;
    }
    #panel_window menubar > menuitem:hover {
      background-color: #1b3454;
    }

    #login_window, #restart_dialog, #shutdown_dialog {
      background-color: rgba(13, 27, 46, 0.92);
      border: 2px solid #3daeb1;
      padding: 8px;
    }
    #content_frame, #buttonbox_frame {
      background: transparent;
      border: none;
    }
    #buttonbox_frame {
      padding-top: 12px;
    }

    entry {
      background: #142640;
      border: 1px solid #28496c;
      caret-color: #64fed8;
      padding: 6px 8px;
    }
    entry:focus {
      border-color: #3daeb1;
    }

    button, combobox button {
      background: #1b3454;
      border: 1px solid #28496c;
    }
    button:hover {
      background: #28496c;
    }
    #login_button {
      background: #3daeb1;
      border-color: #3daeb1;
    }
    #login_button label {
      color: #0d1b2e;
      font-weight: bold;
    }

    menu, .menu, .context-menu {
      background: #142640;
      border: 1px solid #28496c;
    }
    menu menuitem:hover {
      background: #3daeb1;
    }
    menu menuitem:hover label {
      color: #0d1b2e;
    }

    #greeter_infobar {
      background: #142640;
      border-bottom: 1px solid #e07a8f;
    }
  '';
in
{
  services.xserver.displayManager.lightdm = {
    enable = true;
    background = ./norway-wallpaper.jpg;
    greeters.gtk = {
      theme = { name = "Aurora"; package = auroraTheme; };
      clock-format = "%a %d %b  %H:%M";
      indicators = [ "~host" "~spacer" "~clock" "~spacer" "~session" "~power" ];
      extraConfig = ''
        font-name = JetBrainsMono Nerd Font 11
        user-background = false
      '';
    };
  };
}
