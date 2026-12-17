{ config, pkgs, ... }:

{
  # --- Графическая оболочка ---
  programs.niri.enable = true;

  # --- Аудио (PipeWire) ---
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # --- Bluetooth ---
  hardware.bluetooth.enable = true;

  # --- Управление питанием ---
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # --- Polkit и D-Bus ---
  security.polkit.enable = true;
  programs.dconf.enable = true;

  # --- Автомонтирование дисков ---
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # --- Steam ---
  programs.steam.enable = true;

  # --- Flatpak ---
  services.flatpak.enable = true;

  # --- AppImage ---
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  
  # --- Графика ---
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # --- GSettings ---
  environment.sessionVariables.GSETTINGS_SCHEMA_DIR =
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
}
