{ config, pkgs, ... }:

{
  imports = [
    # Аппаратная конфигурация (автогенерируемая, будет лежать рядом)
    ./hardware-configuration.nix
    
    # Системные модули
    ./modules/core.nix
    ./modules/desktop.nix
    ./modules/hardware.nix
    ./modules/user.nix
    ./modules/networking.nix
    ./modules/printing.nix
    
    # Пакеты системы
    ./packages/system-packages.nix
    
    # Сервисы
    ./services/tg-ws-proxy.nix
    ./services/noctalia-processes.nix
    ./services/greeter.nix
    ./services/zapret-rust.nix
  ];

  programs.happ.enable = true;

  # ВАЖНО: Версия должна совпадать с изначальной установкой системы
  system.stateVersion = "26.05";
}
