{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
  };
  environment.systemPackages = with pkgs; [
    git
    ffmpeg-full
    unzip
    pciutils
    zip
    cifs-utils
    samba
    fastfetch
    lact
    usbutils
    gtk3
  ];
  programs.zsh.enable = true;
  programs.dconf.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };
}
