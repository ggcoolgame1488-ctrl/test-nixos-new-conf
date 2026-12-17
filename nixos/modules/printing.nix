{ config, pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = with pkgs; [ hplip ];
    startWhenNeeded = false;   # чтобы ensurePrinters отрабатывал предсказуемо
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.ipp-usb.enable = true;
  programs.system-config-printer.enable = true;

  # Раскомментируешь, когда узнаешь URI реального принтера:
  # hardware.printers = {
  #   ensureDefaultPrinter = "HP";
  #   ensurePrinters = [{
  #     name = "HP";
  #     deviceUri = "usb://HP/...?serial=...";   # или ipp://192.168.0.X/ipp/print
  #     model = "everywhere";
  #     ppdOptions.PageSize = "A4";
  #   }];
  # };
}
