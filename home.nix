{ config, pkgs, ...}:

{
  imports = [ ./oxwm.nix ];

  home.username = "thymen";
  home.homeDirectory = "/home/thymen";
  home.stateVersion = "26.05";

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos btw";
      nrs = "sudo nixos-rebuild switch --flake ~/Projects/dotfiles#nixos --impure"; # Set this to the repo path.
      ncg = "sudo nix-collect-garbage -d";
      nso = "sudo nix-store --optimise";
      nshc = "sudo nix-store --gc";
    };
  };

  home.packages = with pkgs; [
    bat
  ];

  programs.helix = {
    enable = true;
    settings.theme = "nord";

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

    # Custom theme, not in use (select it with settings.theme = "steel")
    themes.steel = builtins.fromTOML (builtins.readFile ./helix/themes/steel.toml);
  };

  # Compositor, started as a systemd user service with the graphical session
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
