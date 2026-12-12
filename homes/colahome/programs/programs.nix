{ pkgs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    resources
    tidal-hifi
    obsidian
    gearlever
    kitty
    ghostty
    grayjay
    code-cursor
    disktui
    woeusb-ng
    r2modman
    mangohud
    mangojuice
    epic-games-launcher
    gpu-screen-recorder
    protonplus
    prismlauncher
    osu-lazer-bin
    #// Window Manager Packages //#
    wl-clipboard
    wayland-protocols
    cava
    nil
    matugen
    qview
    qt6.qtmultimedia
    quickshell
    linux-wallpaperengine
  ];
}
