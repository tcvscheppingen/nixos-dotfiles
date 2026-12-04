{
  description = "Thymen's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # No `follows` here: oxwm builds with zig_0_16 from its own nixos-unstable
    # pin, which the stable 26.05 nixpkgs may not have.
    oxwm.url = "github:tonybanters/oxwm";
  };

  outputs = { nixpkgs, home-manager, oxwm, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        # Builds the oxwm window manager from the same source as the HM module
        oxwm.nixosModules.default
        home-manager.nixosModules.home-manager
        {
          # Makes programs.oxwm available in home.nix
          home-manager.sharedModules = [ oxwm.homeManagerModules.default ];
        }
      ];
    };
  };
}
