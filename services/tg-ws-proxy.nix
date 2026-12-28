{ pkgs, tg-ws-proxy, ... }:

let
  proxyPackage = tg-ws-proxy.packages.${pkgs.stdenv.hostPlatform.system}.default;

  proxyStart = pkgs.writeShellScript "tg-ws-proxy-start" ''
    set -eu
    umask 077

    SECRET_FILE="$STATE_DIRECTORY/secret"

    # Preserve the existing client secret when migrating from the login user.
    # StateDirectory lets systemd update ownership before this script runs.
    if [ ! -s "$SECRET_FILE" ]; then
      tmp="$(${pkgs.coreutils}/bin/mktemp "$STATE_DIRECTORY/.secret.XXXXXX")"
      trap '${pkgs.coreutils}/bin/rm -f -- "$tmp"' EXIT
      ${pkgs.openssl}/bin/openssl rand -hex 16 > "$tmp"
      ${pkgs.coreutils}/bin/mv -- "$tmp" "$SECRET_FILE"
      trap - EXIT
    fi

    SECRET="$(${pkgs.coreutils}/bin/cat "$SECRET_FILE")"

    exec ${proxyPackage}/bin/tg-ws-proxy \
      --host 127.0.0.1 \
      --port 1080 \
      --secret "$SECRET"
  '';
in
{
  users.groups.tg-ws-proxy = { };
  users.users.tg-ws-proxy = {
    isSystemUser = true;
    group = "tg-ws-proxy";
  };

  systemd.services.tg-ws-proxy = {
    description = "Telegram WebSocket Proxy";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];

    serviceConfig = {
      Type = "simple";
      User = "tg-ws-proxy";
      Group = "tg-ws-proxy";
      StateDirectory = "tg-ws-proxy";
      StateDirectoryMode = "0700";
      WorkingDirectory = "/var/lib/tg-ws-proxy";
      UMask = "0077";
      ExecStart = "${proxyStart}";
      Restart = "on-failure";
      RestartSec = 3;

      NoNewPrivileges = true;
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
      PrivateDevices = true;
      ProtectKernelTunables = true;
      ProtectKernelModules = true;
      ProtectKernelLogs = true;
      ProtectControlGroups = true;
      RestrictSUIDSGID = true;
      RestrictRealtime = true;
      LockPersonality = true;
      CapabilityBoundingSet = "";
      RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
    };
  };
}
