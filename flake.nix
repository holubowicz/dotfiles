{
  description = "Modular Nix configuration (nix-darwin & future NixOS) with Hjem";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      hjem,
      nix-homebrew,
      ...
    }:
    let
      discoverHosts =
        dir:
        builtins.attrNames (
          nixpkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir dir)
        );

      mkDarwinHost =
        hostname:
        nix-darwin.lib.darwinSystem {
          specialArgs = {
            inherit inputs self;
          };
          modules = [
            hjem.darwinModules.default
            nix-homebrew.darwinModules.nix-homebrew
            ./modules/common
            ./modules/darwin
            ./hosts/darwin/${hostname}
          ];
        };

      # Future NixOS host helper (uncomment when adding a NixOS machine)
      # mkNixosHost =
      #   hostname:
      #   nixpkgs.lib.nixosSystem {
      #     specialArgs = {
      #       inherit inputs self;
      #     };
      #     modules = [
      #       hjem.nixosModules.default
      #       ./modules/common
      #       ./modules/nixos
      #       ./hosts/nixos/${hostname}
      #     ];
      #   };
    in
    {
      # Build & switch on macOS:
      # $ darwin-rebuild switch --sudo --flake .#<hostname>
      # Hosts are auto-discovered from subdirectories in ./hosts/darwin/
      darwinConfigurations = nixpkgs.lib.genAttrs (discoverHosts ./hosts/darwin) mkDarwinHost;

      # Future NixOS hosts (auto-discovered from ./hosts/nixos/):
      # nixosConfigurations = nixpkgs.lib.genAttrs (discoverHosts ./hosts/nixos) mkNixosHost;
    };
}
