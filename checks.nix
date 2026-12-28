{ pkgs, config }:

let
  noctaliaExport = import ./noctalia/gui-settings.nix { inherit pkgs; };
  noctaliaSettings = (pkgs.formats.toml { }).generate "noctalia-settings.toml" noctaliaExport.settings;
  homeConfig = config.home-manager.users.ilusha;
  kbdlightSettings = pkgs.writeText "kbdlight-sync.toml"
    homeConfig.xdg.configFile."noctalia/kbdlight-sync.toml".text;
in
{
  # Use exactly the Niri package selected by the NixOS configuration.
  # Include the whole directory so relative KDL includes also get validated.
  niri-config = pkgs.runCommand "check-niri-config" {
    nativeBuildInputs = [ config.programs.niri.package ];
  } ''
    export HOME="$TMPDIR"
    niri validate --config ${./home/niri}/config.kdl
    touch "$out"
  '';

  proxy-script = pkgs.runCommand "check-proxy-script" {
    nativeBuildInputs = [ pkgs.shellcheck pkgs.bash ];
  } ''
    bash -n ${config.systemd.services.tg-ws-proxy.serviceConfig.ExecStart}
    shellcheck ${config.systemd.services.tg-ws-proxy.serviceConfig.ExecStart}
    touch "$out"
  '';

  noctalia-settings = pkgs.runCommand "check-noctalia-settings" {
    nativeBuildInputs = [ pkgs.python3 ];
  } ''
    python3 -I - ${noctaliaSettings} ${kbdlightSettings} <<'PY'
    import sys
    import tomllib

    for path in sys.argv[1:]:
        with open(path, "rb") as source:
            tomllib.load(source)
    PY
    touch "$out"
  '';
}
