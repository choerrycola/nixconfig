{ config, pkgs, ... }:

{
  system.stateVersion = "26.11";
  boot = {
    kernelParams = [
      "quiet"
      "splash"
      "loglevel=3"
      "rd.udev.log_level=3"
      "systemd.show_status=false"
      "udev.log_priority=3"
      "sysctl.kernel.kexec_load_disabled=1"
    ];
    kernelPackages = pkgs.linuxPackages_latest;

    loader = {
      systemd-boot = {
        enable = true;
        consoleMode = "auto";
      };

      timeout = 0;
      efi.canTouchEfiVariables = true;
    };

    plymouth = {
      enable = true;
      theme = "spinner";
    };

    consoleLogLevel = 0;
  };
}
