{ pkgs, ... }:

{

  programs.yazi = {
    enable = true;

    settings = {
      opener = {
        edit = [
          {
            run = "micro %s";
            block = true;
            desc = "Edit in micro";
            for = "unix";
          }
        ];
      };

      open = {
        rules = [
          { url = "*/"; use = [ "edit" "open" "reveal" ]; }
          { mime = "text/*"; use = [ "edit" "reveal" ]; }
          { mime = "application/json"; use = [ "edit" "reveal" ]; }
          { mime = "application/toml"; use = [ "edit" "reveal" ]; }
          { mime = "application/x-yaml"; use = [ "edit" "reveal" ]; }
          { mime = "application/javascript"; use = [ "edit" "reveal" ]; }
          { mime = "inode/x-empty"; use = [ "edit" "reveal" ]; }
        ];
      };
    };
  };
}
