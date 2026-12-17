
{ config, pkgs, ... }:

{
  # Основные DNS-серверы
  networking.nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];

  # systemd-resolved
  services.resolved = {
    enable = true;

    settings.Resolve.FallbackDNS = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };
}
