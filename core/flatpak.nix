{ config, pkgs, inputs, ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      #"com.github.tchx84.Flatseal"
      #"app.fluxer.Fluxer"
      #"com.bitwarden.desktop"
      #"io.github.ilya_zlobintsev.LACT"
      #"app.grayjay.Grayjay"
      #"org.jeffvli.feishin"
      #"com.core447.StreamController"
      #"info.febvre.Komikku"
      #"it.mijorus.gearlever" # AppImage
      #"io.github.radiolamp.mangojuice" # Mangohud Settings
      #"com.vysp3r.ProtonPlus" # Proton Downloader
      #"org.nickvision.tubeconverter" # Video Downloader
      #"com.chatterino.chatterino"
      #"io.github.lloura.DuelPy"
      #------Gaming------#
      #"sh.ppy.osu" # osu!
      #"org.vinegarhq.Sober" # Roblox
      #"org.prismlauncher.PrismLauncher" # Minecraft
      #"io.mrarm.mcpelauncher" # Minecraft Bedrock
      #"app.twintaillauncher.ttl" # Mihoyo gacha
      #"org.zdoom.UZDoom" # Doom Launcher
      #"com.pokemmo.PokeMMO"
      #"org.kartkrew.RingRacers"
      #"net.clonehero.CloneHero"
      #"page.codeberg.vendillah.GamepadMirror"
      #------Emulation------#
      # Sony
      #"net.pcsx2.PCSX2" # PS2
      #"net.rpcs3.RPCS3" # PS3
      #"net.shadps4.shadPS4" # PS4
      #"org.ppsspp.PPSSPP" # PSP
      # Sega
      #"com.retrodev.blastem" # Genesis/Mega Drive
      #"io.github.strikerx3.ymir" # Saturn
      #"org.flycast.Flycast" # Dreamcast
      # Nintendo
      #"ca._0ldsk00l.Nestopia" # NES
      #"dev.bsnes.bsnes" # SNES
      #"ca.parallel_launcher.ParallelLauncher" # N64
      #"org.DolphinEmu.dolphin-emu" # GC & Wii
      #"io.github.shiiion.primehack" # Dolphin fork for Metroid Prime Trilogy
      #"info.cemu.Cemu" # Wii U
      #"io.github.ryubing.Ryujinx" # Switch
      #"io.mgba.mGBA" # GBA
      #"net.kuribo64.melonDS" # DS
      #"org.azahar_emu.Azahar" # 3DS
      # Microsoft
      #"com.dosbox_x.DOSBox-X" # DOS
      #"openmsx.openMSX" # MSX
      #"app.xemu.xemu" # Xbox
      #"com.fightcade.Fightcade" # Arcade
    ];
  };
  services.flatpak.update.onActivation = true;
}
