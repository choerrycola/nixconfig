{ config, ... }:

{
  xdg.portal = {
    enable = true;

    config = {
      cosmic = {
        default = [ "cosmic" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
      };

      umbriel = {
        default = [ "umbriel" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
      };
    };
  };
}
