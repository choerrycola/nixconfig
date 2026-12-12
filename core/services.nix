{ config, ... }:

{
  services = {
    dbus.enable = true;
    upower.enable = true;
    printing.enable = false;
    power-profiles-daemon.enable = true;
    udisks2.enable = true;
    accounts-daemon.enable = true;
  };
  security.rtkit.enable = true;
  security.polkit =  {
    enable = true;
    enablePkexecWrapper = true;
  };
}
