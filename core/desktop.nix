{ config, pkgs, ... }:

{ 
  programs.umbriel.enable = true;
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter.enable = true;
  
}
