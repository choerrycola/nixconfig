{ config, pkgs, ... }:

{
  fonts = {
    fontDir.enable = true;
    enableDefaultPackages = true;
    packages = with pkgs; [
      maple-mono.NF-CN
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.droid-sans-mono
      font-awesome
      twemoji-color-font
      openmoji-color
      material-symbols
      gnome-themes-extra
      papirus-icon-theme
      fira-code
      fira-code-symbols
      corefonts
      vista-fonts
      dejavu_fonts
      liberation_ttf
      mplus-outline-fonts.githubRelease
      dina-font
      proggyfonts
    ];
    fontconfig = {
      enable = true;
      hinting.enable = true;
      hinting.style = "slight";
      antialias = true;
      subpixel = {
        rgba = "rgb";  # typical LCD layout
      };
      defaultFonts = {
        serif = [ "Noto Serif" ];
        sansSerif = [ "Inter" "Noto Sans" ];
        monospace = [ "JetBrains Mono" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };
}
