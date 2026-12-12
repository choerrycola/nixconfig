{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "ls -lah";
      gs = "git status";
      btw = "echo i use nixos btw";
      nrs = "sudo nixos-rebuild switch --flake ~/nix#desktop --option cores 0 --option max-jobs auto";
      nr = "sudo nixos-rebuild --flake ~/nix#desktop";
      sss = "ssh -o IPQoS=none cola@192.168.1.165";
      ncg = "sudo nix-collect-garbage -d";
      mm = "scp -r ~/Music/* nixserver@192.168.1.165:/mnt/drive2/music/downloads/complete";
      update = "sudo nixos-rebuild switch --flake ~/nix#desktop --option cores 0 --option max-jobs auto";
    };

  };

  home.sessionVariables = {
    EDITOR = "micro";
    VISUAL = "micro";
  };
}
