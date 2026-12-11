{ config, pkgs, ...}:

{
  imports = [ ./oxwm.nix ];

  home.username = "thymen";
  home.homeDirectory = "/home/thymen";
  home.stateVersion = "26.05";

  home.sessionPath = [ "$HOME/.local/bin" ];

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos btw";
      nrs = "sudo nixos-rebuild switch --flake ~/Projects/nixos-dotfiles#nixos";
      ncg = "sudo nix-collect-garbage -d";
      nso = "sudo nix-store --optimise";
      nsgc = "sudo nix-store --gc";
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

  programs.alacritty = {
    enable = true;
    settings = {
      window.opacity = 0.9;
      font.normal = {
         family = "JetBrains Mono Nerd Font";
         style = "Regular";
       };
      font.size = 11.0;
    };
    theme = "nord";
  };

programs.zed-editor = {
  enable = true;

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
      dark = "Nord Darker";
    };

    lsp.rust-analyzer.binary.path =
      "/run/current-system/sw/bin/rust-analyzer";
  };
};

}
