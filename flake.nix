{
  description = "The Main Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium-flake = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
    };
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
    };
    dux-greeter = {
      url = "github:duxlabs-dev/dux-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur.url = "github:nix-community/NUR";
    umbriel.url = "github:noctalia-dev/umbriel";
    luciole.url = "github:noctalia-dev/luciole";
    eacnix.url = "github:samos667/eacnix";
    vice.url = "github:splitshotz/Vice";
    nixcord.url = "github:4evy/nixcord";
  };

  outputs = { self, nixpkgs, ... }@inputs:
  let
    system = "x86_64-linux";
    mkHost = hostName: nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit inputs;
      };
      modules = [
        ./hosts/${hostName}
      ];
    };
    desktop = mkHost "desktop";
  in {
    nixosConfigurations.desktop = desktop;
    nixosConfigurations.laptop = mkHost "laptop";
    # Current hostname is still nixos until the first switch to this flake.
    nixosConfigurations.nixos = desktop;
  };
}
