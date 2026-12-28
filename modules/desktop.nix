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
  nixpkgs.overlays = [
    (final: prev: {
      appimage-run = prev.appimage-run.override {
        extraPkgs = p: [
          p.libgpg-error
          p.bubblewrap
          p.glycin-loaders
          p.shared-mime-info
          p.gst_all_1.gst-plugins-good
          p.gst_all_1.gst-plugins-bad
          p.gst_all_1.gst-libav
        ];
        buildFHSEnv = args: prev.buildFHSEnv (args // {
          profile = (args.profile or "") + ''
            # Явные пути нужны и приложениям, использующим библиотеки из /nix/store.
            export XDG_DATA_DIRS="${prev.glycin-loaders}/share:${prev.shared-mime-info}/share:$XDG_DATA_DIRS"
            export GST_PLUGIN_SCANNER="${prev.lib.getLib prev.gst_all_1.gstreamer}/libexec/gstreamer-1.0/gst-plugin-scanner"
            export GST_PLUGIN_SCANNER_1_0="$GST_PLUGIN_SCANNER"
            export GST_PLUGIN_PATH_1_0="${prev.lib.makeSearchPath "lib/gstreamer-1.0" (with prev.gst_all_1; [
              gstreamer
              gst-plugins-base
              gst-plugins-good
              gst-plugins-bad
              gst-plugins-ugly
              gst-libav
            ])}''${GST_PLUGIN_PATH_1_0:+:$GST_PLUGIN_PATH_1_0}"
          '';
        });
      };
    })
  ];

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
