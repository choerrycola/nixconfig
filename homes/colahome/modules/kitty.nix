{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMonoNL Nerd Font Mono";
      size = 11.15;
    };

    settings = {
      background_opacity = "0.92";

      text_composition_strategy = "platform";

      confirm_os_window_close = 0;
      hide_window_decorations = "yes";
      dynamic_background_opacity = "yes";

      adjust_line_height = 2;
      adjust_column_width = 0;

      foreground = "#c8d0d8";
      background = "#1b1d20";

      cursor = "#9ca3af";

      selection_background = "#3d4450";
      selection_foreground = "#d8dee9";

      color0 = "#1f2329";
      color1 = "#c67b7b";
      color2 = "#89a87c";
      color3 = "#c0aa73";
      color4 = "#6e97c4";
      color5 = "#a48fc0";
      color6 = "#7da7b0";
      color7 = "#bcc4cb";

      color8 = "#4b5563";
      color9 = "#d48c8c";
      color10 = "#97b88b";
      color11 = "#cfbb86";
      color12 = "#82a9d4";
      color13 = "#b09cd0";
      color14 = "#8bb6c0";
      color15 = "#d7dde3";
    };
  };
}
