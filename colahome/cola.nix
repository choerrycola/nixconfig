{ pkgs, ... }:

{
  imports = [
    ./modules/wiremix.nix
    ./modules/yazi.nix
    ./modules/zsh.nix
    ./modules/kitty.nix
    ./modules/micro.nix
    ./modules/gtk.nix
    ./modules/dms.nix
    ./programs/helium.nix
    ./modules/umbriel.nix
    ./programs/firefox.nix
    ./programs/discord.nix
    ./programs/programs.nix
    ./programs/spotify.nix
  ];

  home.username = "cola";
  home.homeDirectory = "/home/cola";
  xdg.enable = true;

  home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
      gtk.enable = true;
      x11.enable = true;
  };

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  home.sessionVariables = {
    EDITOR = "micro";
    VISUAL = "micro";
    TERMINAL = "kitty";
  };
}
