{ config, lib, pkgs, ... }:

let
  # Keep native KDL: this also preserves the blur extensions of this niri build.
  configFiles = [
    "config.kdl"
    "cfg/animation.kdl"
    "cfg/autostart.kdl"
    "cfg/display.kdl"
    "cfg/input.kdl"
    "cfg/keybinds.kdl"
    "cfg/layout.kdl"
    "cfg/misc.kdl"
    "cfg/rules.kdl"
  ];
in
{
  xdg.configFile = lib.genAttrs (map (name: "niri/${name}") configFiles) (name: {
    source = ./niri + "/${lib.removePrefix "niri/" name}";
    # Skip the collision check; niriConfigMigration backs up regular files
    # after writeBoundary, before Home Manager replaces them with symlinks.
    force = true;
  });

  # Existing hand-written files are kept as timestamped backups on migration.
  # Do not force-overwrite them or set a global Home Manager backup policy.
  home.activation.niriConfigMigration = lib.hm.dag.entryBetween
    [ "linkGeneration" ] [ "writeBoundary" ] ''
      for relative in ${lib.escapeShellArgs configFiles}; do
        target=${lib.escapeShellArg "${config.xdg.configHome}/niri"}/"$relative"
        if [ -e "$target" ] && [ ! -L "$target" ]; then
          run ${pkgs.coreutils}/bin/mv --backup=numbered -- \
            "$target" "$target.before-home-manager"
        fi
      done
    '';

  # Noctalia regenerates this include when the wallpaper/theme changes.
  # Seed the captured palette on fresh installs, but never make it a store
  # symlink and never overwrite a palette that Noctalia has already generated.
  home.activation.niriNoctaliaPaletteSeed = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    target=${lib.escapeShellArg "${config.xdg.configHome}/niri/noctalia.kdl"}
    if [ ! -e "$target" ]; then
      run ${pkgs.coreutils}/bin/mkdir -p -- "$(${pkgs.coreutils}/bin/dirname -- "$target")"
      run ${pkgs.coreutils}/bin/install -m 644 -- ${./niri/noctalia.kdl} "$target"
    fi
  '';
}
