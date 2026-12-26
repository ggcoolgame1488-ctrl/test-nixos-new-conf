{ config, pkgs, ... }:

{
  imports = [
    ./colorful-p15-backlight.nix
  ];

  # --- NVIDIA ---
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [ intel-media-driver ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # --- Подсветка клавиатуры COLORFUL P15 ---
  hardware.colorfulP15Backlight = {
    enable = true;
    forceType = 6;
    group = "users";
    enableGui = true;
    enableFnKeys = true;
    enableResumeRestore = true;
  };

  systemd.services.kbdlight-restore.after = [ "systemd-modules-load.service" ];
  systemd.services.kbdlight-keys.after = [ "systemd-modules-load.service" ];
}
