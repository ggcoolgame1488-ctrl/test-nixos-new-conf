{ config, lib, pkgs, ... }:

{
  # --- Ядро системы ---
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto;

  # Запасной пункт GRUB на случай проблем с новым ядром.
  specialisation.cachyos-lts.configuration = {
    boot.kernelPackages = lib.mkForce pkgs.cachyosKernels.linuxPackages-cachyos-lts-lto;
    boot.loader.grub.configurationName = "CachyOS LTS LTO";
  };

  # --- Загрузчик GRUB ---
  boot.loader = {
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      useOSProber = true;
      minegrub-world-sel = {
        enable = true;
        customIcons = [
          {
            inherit (config.system) name;
            lineTop = with config.system.nixos; distroName + " " + codeName + " (" + version + ")";
            lineBottom = "Survival Mode, No Cheats, Version: " + config.system.nixos.release;
            imgName = "nixos";
          }
          {
            name = "UEFI Firmware Settings";
            lineTop = "UEFI Firmware Settings";
            lineBottom = "Hardcore Mode, Version: UEFI";
            imgName = "options";
          }
        ];
      };
    };
    efi.canTouchEfiVariables = true;
  };

  # --- Сеть ---
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.firewall.checkReversePath = "loose";

  # --- Локаль и время ---
  time.timeZone = "Europe/Samara";

  i18n.defaultLocale = "ru_RU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # --- Раскладка клавиатуры ---
  services.xserver.xkb = {
    layout = "us,ru";
    variant = "";
  };

  # --- Автоматическая очистка мусора ---
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  boot.loader.grub.configurationLimit = 5;

  # --- Экспериментальные функции Nix ---
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://cache.lantian.pub/lantian"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
  };
}
