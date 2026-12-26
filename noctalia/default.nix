{ config, pkgs, lib, ... }:
let
  backup = import ./gui-settings.nix { inherit pkgs; };
  seed = (pkgs.formats.toml { }).generate "noctalia-settings.toml" backup.settings;
in
{
  # Keep the exported restore command available without using <nixpkgs>.
  home.packages = [ backup ];

  # Seed a new installation, but never overwrite settings edited in the GUI.
  home.activation.noctaliaSettingsSeed = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
      dir="$NOCTALIA_STATE_HOME/noctalia"
    else
      dir="''${XDG_STATE_HOME:-$HOME/.local/state}/noctalia"
    fi
    if [ ! -e "$dir/settings.toml" ]; then
      run mkdir -p "$dir"
      run install -m 644 ${seed} "$dir/settings.toml"
      run touch "$dir/.setup-complete"
    fi
  '';

  # The plugin exports atomically, so it needs a writable directory, not a symlink.
  # Only this subdirectory is user-owned; the rest of /etc/nixos stays root-owned.
}
