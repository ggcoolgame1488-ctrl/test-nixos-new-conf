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
    gh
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
    claude-code
    # --- Фетчи ---
    spinfetch
  ];

  # Декларативный конфиг spinfetch (~/.config/spinfetch/config.toml).
  # Будет симлинком из стора (read-only): настройки меняются здесь + rebuild.
  # Если хочешь редактировать конфиг руками — просто удали этот блок.
  xdg.configFile."spinfetch/config.toml".text = ''
    model = "nixos"
    theme = "auto"
    animation = "orbit"   # orbit, spin, flip, swing
    speed = 1.0
    time = 0              # 0 = бесконечно
    color = true
  '';
}
