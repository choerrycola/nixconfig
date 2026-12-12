{ config, pkgs, ...}:

{
  hardware.amdgpu = {
    overdrive.enable = true;
  };
  services.lact.enable = true;
  hardware.steam-hardware.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
