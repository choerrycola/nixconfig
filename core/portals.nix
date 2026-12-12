{ ... }:

{
  xdg.portal = {
    enable = true;
    config.common = {
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
    };
  };
}
