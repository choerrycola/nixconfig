{ config, pkgs, ... }:

{
  users.users = {
    cola = {
      isNormalUser = true;
      description = "cola";
      extraGroups = [ "networkmanager" "wheel" "storage" "fuse" "libvirtd" "kvm" ];
      shell = pkgs.zsh;
    };
  };
}
