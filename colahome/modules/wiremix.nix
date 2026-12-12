{ config, pkgs, ... }:

{
  programs.wiremix = {
    enable = true;

    settings = {
      keybindings = [
        {
          key = "Esc";
          action = "Exit";
        }
      ];
    };
  };
}
