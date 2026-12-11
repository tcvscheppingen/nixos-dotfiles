{ config, pkgs, ...}:

{
  imports = [ ./qutebrowser.nix ./dunst.nix ];

  home.username = "thymen";
  home.homeDirectory = "/home/thymen";
  home.stateVersion = "26.05";

  home.sessionPath = [ "$HOME/.local/bin" ];

  programs.bash = {
    enable = true;
    shellAliases = {
      ff = "fastfetch";
      ll = "ls -la";
      nrs = "sudo nixos-rebuild switch --flake ~/Projects/nixos-dotfiles#nixos";
      nrb = "sudo nixos-rebuild boot --flake ~/Projects/nixos-dotfiles#nixos";
      ncg = "sudo nix-collect-garbage -d";
      nso = "sudo nix-store --optimise";
      nsgc = "sudo nix-store --gc";
    };
    initExtra = ''
      PS1='\[\e[36m\]\u@\h\[\e[0m\] \[\e[34m\]\w\[\e[0m\] \[\e[35m\]λ\[\e[0m\] '
    '';
  };

  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "nixos";
        color = { "1" = "blue"; "2" = "cyan"; };
        padding.right = 3;
      };
      display = {
        separator = "  ";
        color = { keys = "cyan"; title = "blue"; };
      };
      modules = [
        "title"
        "separator"
        { type = "os"; key = "os  "; format = "{pretty-name}"; }
        { type = "wm"; key = "wm  "; format = "{pretty-name}"; }
        { type = "packages"; key = "pack"; }
        { type = "terminal"; key = "term"; }
        { type = "shell"; key = "sh  "; format = "{pretty-name}"; }
        { type = "memory"; key = "mem "; }
        { type = "custom"; key = "font"; format = "JetBrains Mono Nerd Font"; }
        { type = "custom"; key = "edit"; format = "helix"; }
        { type = "custom"; key = "wall"; format = "norway-wallpaper.jpg"; }
        { type = "custom"; key = "pal "; format = "aurora"; }
        "break"
        { type = "colors"; symbol = "circle"; }
      ];
    };
  };

  home.packages = with pkgs; [
    bat
  ];

  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings.theme = "aurora";
    themes.aurora = import ./helix-aurora.nix;
    settings.editor = {
      # st supports true colour but doesn't set COLORTERM, so Helix can't tell
      true-color = true;
      color-modes = true;
    };

    languages = {
      language-server.rust-analyzer = {
        command = "/run/current-system/sw/bin/rust-analyzer";
        config.cargo.features = "all";
      };
      language = [
        {
          name = "rust";
          formatter.command = "/run/current-system/sw/bin/rustfmt";
          auto-format = true;
        }
      ];
    };
  };

  services.picom = {
    enable = true;
    backend = "xrender";
  };

programs.zed-editor = {
  enable = true;
  themes.aurora = ./zed-aurora.json;

  userSettings = {
    cli_default_open_behavior = "existing_window";

    markdown_preview.font_size = 12.0;
    agent_buffer_font_size = 12.0;
    terminal.font_size = 12.0;

    telemetry = {
      diagnostics = false;
      metrics = false;
      anthropic_retention = false;
    };

    icon_theme = "Zed (Default)";
    ui_font_size = 15.0;
    buffer_font_size = 14.0;

    theme = {
      mode = "dark";
      light = "One Light";
      dark = "Aurora";
    };

    lsp.rust-analyzer.binary.path =
      "/run/current-system/sw/bin/rust-analyzer";
  };
};

}
