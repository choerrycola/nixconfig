{ config, ... }:

{
  networking.networkmanager = {
    enable = true;
    wifi.powersave = false;
  };
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };	
}
