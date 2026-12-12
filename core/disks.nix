{ config, ... }:

#//Put your extra hard drives here

{
  #fileSystems."" = {
    #device = "/dev/disk/by-uuid/";
    #fsType = "";
  #};
}
