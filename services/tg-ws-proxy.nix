
{ pkgs, tg-ws-proxy, ... }:

let
  # Готовый пакет из твоего Flake
  proxyPackage = tg-ws-proxy.packages.${pkgs.system}.default;

  # Создаём постоянный секрет при первом запуске
  proxyStart = pkgs.writeShellScript "tg-ws-proxy-start" ''
    set -eu

    SECRET_FILE="/var/lib/tg-ws-proxy/secret"

    if [ ! -s "$SECRET_FILE" ]; then
      ${pkgs.openssl}/bin/openssl rand -hex 16 > "$SECRET_FILE"
      ${pkgs.coreutils}/bin/chmod 600 "$SECRET_FILE"
    fi

    SECRET="$(${pkgs.coreutils}/bin/cat "$SECRET_FILE")"

    exec ${proxyPackage}/bin/tg-ws-proxy \
      --host 127.0.0.1 \
      --port 1080 \
      --secret "$SECRET"
  '';

in {
  systemd.services.tg-ws-proxy = {
    description = "Telegram WebSocket Proxy";

    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];

    serviceConfig = {
      Type = "simple";

      User = "ilusha";

      StateDirectory = "tg-ws-proxy";
      StateDirectoryMode = "0700";

      WorkingDirectory = "/var/lib/tg-ws-proxy";

      ExecStart = "${proxyStart}";

      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}
