{ configs, pkgs, ... }:
{
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      systemd
    ];
  };
  systemd.tmpfiles.rules = [
    "d /usr/lib/systemd/system 0755 root root -"
    "d /usr/local/bin 0755 root root -"
  ];

  eacnix.enable = true;
  eacnix.boot.addToBootOrder = true;
}
