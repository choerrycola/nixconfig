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
      nrs = "sudo nixos-rebuild switch --flake ~/nix --option cores 0 --option max-jobs auto";
      nr = "sudo nixos-rebuild --flake ~/nix";
      sss = "ssh -o IPQoS=none cola@192.168.1.165";
      ncg = "sudo nix-collect-garbage -d";
      mm = "scp -r ~/Music/* nixserver@192.168.1.165:/mnt/drive2/music/downloads/complete";
      update = "sudo nixos-rebuild switch --flake ~/nix --option cores 0 --option max-jobs auto";
    };
    initContent = ''
    nixpush() {
      cd ~/nix || return

      # Protect hardware configuration
      if git diff --cached --name-only | grep -qx 'hardware-configuration.nix'; then
        echo "ERROR: hardware-configuration.nix is staged!"
        return 1
      fi

      # Stage everything except hardware configuration
      git add -A -- . ':!hardware-configuration.nix' || return

      # Check staged files
      if git diff --cached --name-only | grep -qx 'hardware-configuration.nix'; then
        echo "ERROR: hardware-configuration.nix is staged!"
        return 1
      fi

      if git diff --cached --quiet; then
        echo "Nothing to commit."
        return 0
      fi

      git status
      echo ""
      read "confirm?Commit and push these changes? [y/N] "

      [[ "$confirm" == [yY] ]] || return 1

      git commit -m "''${1:-Update NixOS configuration}" &&
        git push
    }
  '';
  };

  home.sessionVariables = {
    EDITOR = "micro";
    VISUAL = "micro";
  };
}
