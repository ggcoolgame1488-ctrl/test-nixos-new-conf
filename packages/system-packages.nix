{ config, pkgs, ... }:

let
  # Python с пакетами, необходимыми для плагина Ruh VPN
  ruhVpnPython = pkgs.python3.withPackages (ps: with ps; [
    pydantic
    aiofiles
    aiohttp
    aiohttp-socks
  ]);
in
{
  nixpkgs.config.allowUnfree = true;

  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };
  
  
  programs.gpu-screen-recorder.enable = true;

  # Постоянная символическая ссылка на интерпретатор для настройки backend_python
  environment.etc."ruh-vpn/python3".source = "${ruhVpnPython}/bin/python3";

  environment.systemPackages = with pkgs; [
    # --- Базовые утилиты ---
    vim
    wget
    curl
    git
    micro
    efibootmgr

    # --- Терминал и оболочка ---
    fish
    starship
    kitty
    alacritty
    eza
    bat
    btop
    fastfetch
    unimatrix

    # --- Сеть и безопасность ---
    openssh
    sshpass
    sing-box
    libsecret
    libcap
    nftables
    iproute2
    procps

    # --- Файловые системы ---
    ntfs3g
    exfatprogs

    # --- Мультимедиа ---
    ffmpeg
    wl-clipboard
    xwayland-satellite

    # --- Запись экрана ---
    grim
    slurp
    hyprpicker
    bc
    jq
    xdg-utils
    wl-screenrec
    gpu-screen-recorder
    mpv
    swappy
    imagemagick
    zbar

    # --- OCR и перевод ---
    (tesseract.override {
      enableLanguages = [ "eng" "rus" ];
    })
    translate-shell

    # --- Системные утилиты ---
    noctalia
    steam-run

    # --- Системные библиотеки ---
    glib
    gsettings-desktop-schemas

    # --- Python окружение ---
    ruhVpnPython
  ];

  # --- Шрифты ---
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    noto-fonts-color-emoji
  ];
}
