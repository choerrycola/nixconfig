{ config, pkgs, inputs, nixcord, ... }:

{
  programs.nixcord = {
    enable = true;
    discord.enable = true;
    discord.vencord.enable = true;
    discord.silenceNoModClientWarning = true;
    vesktop.enable = true;
  };
}
