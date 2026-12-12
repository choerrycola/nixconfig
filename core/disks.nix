{ config, ... }:

{
  fileSystems."/mnt/bigdrive" = {
    device = "/dev/disk/by-uuid/f129ad30-f27a-4f83-bfb7-b2e651e7fb8f";
    fsType = "ext4";
  };
}