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
  outputs = { self, nixpkgs, home-manager, nix-flatpak, spicetify-nix, nixcord, vice, eacnix, luciole, dux-greeter, dms, nur, ... }@inputs:
  let
    system = "x86_64-linux";
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit inputs;
      };
        modules = [
           ({ ... }: {
             nixpkgs.overlays = [
               inputs.nur.overlays.default
             ];
           })
          ./core/hw.nix
          ./core/services.nix
          ./core/network.nix
          ./core/appimage.nix
          ./core/audio.nix
          ./core/users.nix
          ./core/fortnite.nix
          ./core/desktop.nix
          ./core/timelocale.nix
          #./core/portals.nix
          ./core/packages.nix
          ./core/boot.nix
          ./core/fonts.nix
          ./hardware-configuration.nix
          eacnix.nixosModules.default
          inputs.spicetify-nix.nixosModules.default
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              inherit inputs;
            };
            home-manager.users.cola = {
              imports = [
                ./colahome/cola.nix
              ];
            };
            home-manager.sharedModules = [
              inputs.nixcord.homeModules.nixcord
            ];
          }
        ];
     };
  };
}
