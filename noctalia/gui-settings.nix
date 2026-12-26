# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/ilusha/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./gui-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    bar.default = {
      center = [ "w-engine-widget" "clock" "widget" ];
      end = [
        "media"
        "tray"
        "notifications"
        "clipboard"
        "network"
        "bluetooth"
        "volume"
        "brightness"
      ];
      start = [ "workspaces" "vpn_widget" ];
    };
    config_version = 16;
    desktop_widgets = {
      grid = {
        cell_size = 8;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = { };
      widget_order = [ ];
    };
    location.auto_locate = true;
    lockscreen_widgets = {
      enabled = false;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget."lockscreen-login-box@eDP-1" = {
        box_height = 196.0;
        box_width = 810.0;
        cx = 960.0;
        cy = 898.0;
        output = "eDP-1";
        placement_height = 1080.0;
        placement_width = 1920.0;
        rotation = 0.0;
        settings = {
          background_color = "surface_container";
          background_opacity = 0.88;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = true;
          show_weather = true;
        };
        type = "login_box";
      };
      widget_order = [ "lockscreen-login-box@eDP-1" ];
    };
    plugin_settings = {
      "alexander/screen-toolkit" = {
        selected-ocr-lang = "eng,rus";
        video-path = "/home/ilusha/Videos";
      };
      "dmopp/settings-to-nix" = {
        panel_open_near_click = true;
        panel_position = "top_center";
        target_path = "/etc/nixos/noctalia/gui-settings.nix";
      };
      "umedbazarov/ruh-vpn".backend_python = "/etc/ruh-vpn/python3";
    };
    plugins.enabled = [
      "umedbazarov/ruh-vpn"
      "tadomika_ari/w-engine"
      "alexander/screen-toolkit"
      "tordex/processes"
      "dmopp/settings-to-nix"
    ];
    shell = {
      greeter_sync.auto_sync = true;
      panel.open_near_click_control_center = true;
    };
    theme = {
      source = "wallpaper";
      templates = {
        builtin_ids = [ "kitty" "niri" ];
        community_ids = [ "claude-code" ];
      };
      wallpaper_scheme = "dysfunctional";
    };
    widget = {
      vpn_widget.type = "umedbazarov/ruh-vpn:vpn_widget";
      w-engine-widget.type = "tadomika_ari/w-engine:w-engine-widget";
      widget.type = "alexander/screen-toolkit:widget";
    };
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
