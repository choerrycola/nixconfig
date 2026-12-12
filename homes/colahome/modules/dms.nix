{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.dms.homeModules.dank-material-shell
    inputs.luciole.homeModules.default
  ];
  programs.dank-material-shell = {
   enable = true;

    systemd = {
      enable = true;
      restartIfChanged = true;
    };
  };
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };

}
