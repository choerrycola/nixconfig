{ config, ... }:

#//Put your extra drives here with "sudo blkid"

{
  #fileSystems."" = {
    #device = "/dev/disk/by-uuid/";
    #fsType = "";
  #};
}
