# Copy this host later: generate hardware-configuration.nix with setup.sh, then
# add nixosConfigurations.laptop in flake.nix (same pattern as desktop).
{ inputs, ... }:

{
  networking.hostName = "laptop";

  imports = [
    ./hardware-configuration.nix
    ../../core/hw.nix
    ../../core/services.nix
    ../../core/network.nix
    ../../core/appimage.nix
    ../../core/audio.nix
    ../../core/users.nix
    ../../core/fortnite.nix
    ../../core/desktop.nix
    ../../core/timelocale.nix
    ../../core/packages.nix
    ../../core/boot.nix
    ../../core/fonts.nix
    ../../core/disks.nix
    inputs.eacnix.nixosModules.default
    inputs.spicetify-nix.nixosModules.default
    inputs.nix-flatpak.nixosModules.nix-flatpak
    inputs.home-manager.nixosModules.home-manager
    {
      nixpkgs.overlays = [
        inputs.nur.overlays.default
      ];
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.extraSpecialArgs = {
        inherit inputs;
      };
      home-manager.users.cola = {
        imports = [
          ../../homes/colahome/cola.nix
        ];
      };
      home-manager.sharedModules = [
        inputs.nixcord.homeModules.nixcord
      ];
    }
  ];
}
