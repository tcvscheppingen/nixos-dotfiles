{ config, pkgs, ... }:

  let
    miffyLogo = pkgs.writeText "miffy.txt" ''
    ⢀⡴⠶⢶⡀⠀⠀⠀⣠⡴⢦⡀⠀⠀⠀
⠀⠀⠀⡞⠀⠀⠀⢻⠀⠀⣰⠋⠀⠀⢹⡄⠀⠀
⠀⠀⢸⡇⠀⠀⠀⠈⡇⠀⡟⠀⠀⠀⢸⠇⠀⠀
⠀⠀⢸⡇⠀⠀⠀⠀⣇⢸⡇⠀⠀⠀⢸⠃⠀⠀
⠀⠀⠘⡇⠀⠀⠀⠀⡇⢸⠀⠀⠀⠀⡞⠀⠀⠀
⠀⠀⠀⣹⠀⠀⠀⠀⠛⠛⠀⠀⠀⠼⣅⠀⠀⠀
⠀⣠⠞⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢳⡀⠀
⣰⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⡄
⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡇
⣯⠀⠀⢰⡆⠀⠀⠀⠀⠀⠀⠀⣴⠀⠀⠀⢸⠇
⠹⣄⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⣠⠟⠀
⠀⠙⠦⣤⣀⠀⠀⠛⠛⠂⠀⢀⣀⡤⠞⠃⠀⠀
⠀⠀⠀⠀⠉⠉⠉⠛⠛⠉⠉⠉⠁⠀⠀⠀⠀⠀
    '';
  in

{
  imports = [ ./dunst.nix ];

  home.username = "thymen";
  home.homeDirectory = "/home/thymen";
  home.stateVersion = "26.05";

  home.sessionPath = [
    "$HOME/.cargo/bin"
    "$HOME/.local/bin"
  ];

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
      gp = "git push";
      gu = "git add -u";
    };
    initExtra = ''
      PS1='\[\e[1;31m\][\[\e[33m\]\u\[\e[32m\]@\[\e[34m\]\H \[\e[35m\]\w\[\e[31m\]]\[\e[39m\]λ\[\e[0m\] '
    '';
  };

  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "${miffyLogo}";
        type = "file-raw";
        color = {
          "1" = "blue";
          "2" = "cyan";
        };
        padding.right = 3;
        padding.top = 2;
        padding.left = 3;
      };
      display = {
        separator = "  ";
        color = {
          keys = "green";
          title = "yellow";
        };
      };
      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = "os  ";
          format = "{pretty-name}";
        }
        {
          type = "wm";
          key = "wm  ";
          format = "{pretty-name}";
        }
        {
          type = "packages";
          key = "pack";
        }
        {
          type = "terminal";
          key = "term";
        }
        {
          type = "shell";
          key = "sh  ";
          format = "{pretty-name}";
        }
        {
          type = "memory";
          key = "mem ";
        }
        {
          type = "custom";
          key = "font";
          format = "JetBrainsMono Nerd Font";
        }
        {
          type = "custom";
          key = "edit";
          format = "helix";
        }
        {
          type = "custom";
          key = "wall";
          format = "miffy-clay.png";
        }
        {
          type = "custom";
          key = "pal ";
          format = "miffy";
        }
        "break"
        {
          type = "colors";
          symbol = "square";
        }
      ];
    };
  };

  services.redshift = {
    enable = true;
    temperature = {
      day = 6500;
      night = 3000;
    };
    provider = "manual";
    latitude = 52.043;
    longitude = 5.677;

  };

  home.packages = with pkgs; [
    bat
  ];

  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings.theme = "nord";
    settings.editor = {
      true-color = true;
      color-modes = true;
    };

    languages = {
      language-server.rust-analyzer = {
        command = "/run/current-system/sw/bin/rust-analyzer";
        config.cargo.features = "all";
      };
      language-server.clangd.command = "/run/current-system/sw/bin/clangd";
      language-server.nil.command = "/run/current-system/sw/bin/nil";
      language-server.astro-ls = {
        command = "/run/current-system/sw/bin/astro-ls";
        args = [ "--stdio" ];
        config.typescript.tsdk = "${pkgs.typescript}/lib/node_modules/typescript/lib";
      };
      language = [
        {
          name = "c";
          language-servers = [ "clangd" ];
        }
        {
          name = "nix";
          language-servers = [ "nil" ];
          formatter.command = "/run/current-system/sw/bin/nixfmt";
          auto-format = true;
        }
        {
          name = "astro";
          language-servers = [ "astro-ls" ];
        }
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
    extensions = [
      "nix"
      "astro"
    ];

    userSettings = {
      cli_default_open_behavior = "existing_window";

      markdown_preview.font_size = 13.0;
      agent_buffer_font_size = 13.0;
      terminal.font_size = 13.0;

      telemetry = {
        diagnostics = false;
        metrics = false;
        anthropic_retention = false;
      };

      icon_theme = "Zed (Default)";
      ui_font_size = 13.0;
      buffer_font_size = 13.0;

      theme = {
        mode = "dark";
        light = "One Light";
        dark = "Nord Dark";
      };

      lsp.rust-analyzer.binary.path = "/run/current-system/sw/bin/rust-analyzer";
      lsp.clangd.binary.path = "/run/current-system/sw/bin/clangd";
      lsp.nil.binary.path = "/run/current-system/sw/bin/nil";
      lsp.astro-language-server = {
        binary = {
          path = "/run/current-system/sw/bin/astro-ls";
          arguments = [ "--stdio" ];
        };
        initialization_options.typescript.tsdk = "${pkgs.typescript}/lib/node_modules/typescript/lib";
      };
      languages.Nix.language_servers = [
        "nil"
        "!nixd"
      ];
    };
  };

}
