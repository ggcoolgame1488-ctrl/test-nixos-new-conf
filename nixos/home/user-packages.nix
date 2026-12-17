{ config, pkgs, ... }:

{
  # Пакеты, которые нужны только пользователю ilusha
  # (не устанавливаются в систему глобально)
  home.packages = with pkgs; [
    # --- Игры и связанные утилиты ---
    steam-run
    linux-wallpaperengine

    # --- Дополнительные утилиты ---
    appimage-run
    fuse3
    
    # --- Мессенджеры ---
    ayugram-desktop
    vesktop

    # --- Браузер ---
    firefox

    # --- Файловый менеджер ---
    nautilus

    # --- Торрент ---
    qbittorrent

    # --- Темы и курсоры ---
    capitaine-cursors
    adw-gtk3
    adwaita-icon-theme
    gnome-themes-extra

    # --- ИИ-шки ---
    opencode
  ];
}
