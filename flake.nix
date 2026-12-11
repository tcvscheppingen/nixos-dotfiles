{
  description = "Thymen's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # No `follows`: oxwm needs a zig that only its own nixpkgs pin has.
    oxwm.url = "github:tonybanters/oxwm";
  };

  outputs = { nixpkgs, home-manager, oxwm, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        # nixpkgs has its own oxwm module with the same options; disable it
        # so they don't clash.
        oxwm.nixosModules.default
        { disabledModules = [ "services/x11/window-managers/oxwm.nix" ]; }
        home-manager.nixosModules.home-manager
        {
          home-manager.sharedModules = [ oxwm.homeManagerModules.default ];
        }
      ];
    };
  };
}
