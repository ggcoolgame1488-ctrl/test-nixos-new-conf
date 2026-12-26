{ config, pkgs, ... }:

let
  esc = builtins.fromJSON "\"\\u001b\"";
in
{
  programs.fastfetch = {
    enable = true;

    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

      logo = {
        source = "nixos";
        color = {
          "1" = "#e49063";
          "2" = "#51afe1";
        };
      };

      display = {
        separator = " : ";
        key = {
          width = 0;
          paddingLeft = 2;
        };
        color = {
          keys = "#e49067";
          title = "#51afe1";
        };
        percent = {
          color = {
            green = "#add260";
            yellow = "#ecb093";
            red = "#cc744a";
          };
        };
      };

      modules = [
        { type = "custom"; format = "${esc}[36m    󰄛  コンピューター"; }
        { type = "custom"; format = "┌──────────────────────────────────────────┐"; }
        { type = "custom"; key = "󰌢 Laptop"; format = "Colorful Evol P15 24"; keyColor = "red"; }
        { type = "os"; key = " OS"; format = "{2}"; keyColor = "red"; }
        { type = "kernel"; key = " Kernel"; format = "{2}"; keyColor = "red"; }
        { type = "packages"; key = "󰏗 Packages"; format = "{nix-all} (nix), {flatpak-all} (flatpak)"; keyColor = "green"; }
        { type = "display"; key = "󰍹 Display"; format = "{1}x{2} @ {3}Hz [{7}]"; keyColor = "green"; }
        { type = "terminal"; key = ">_ Terminal"; keyColor = "yellow"; }
        { type = "wm"; key = "󱗃 WM"; format = "{2}"; keyColor = "yellow"; }
        { type = "custom"; format = "└──────────────────────────────────────────┘"; }
        "break"
        { type = "title"; key = ""; format = "{6} {7} {8}"; }
        { type = "custom"; format = "┌──────────────────────────────────────────┐"; }
        { type = "cpu"; format = "{name:-32}"; key = " CPU"; keyColor = "blue"; }
        { type = "gpu"; hideType = "integrated"; format = "{2}"; key = "󰊴 GPU"; keyColor = "blue"; }
        { type = "gpu"; hideType = "integrated"; format = "{driver:-25}"; key = " GPU Driver"; keyColor = "magenta"; }
        { type = "memory"; key = " Memory"; keyColor = "magenta"; }
        {
          type = "command";
          key = "󱦟 OS Age";
          keyColor = "red";
          text = "birth_install=$(stat -c %W /); current=$(date +%s); time_progression=$((current - birth_install)); days_difference=$((time_progression / 86400)); echo $days_difference days";
        }
        { type = "uptime"; key = "󱫐 Uptime"; keyColor = "red"; }
        { type = "custom"; format = "└──────────────────────────────────────────┘"; }
        { type = "colors"; paddingLeft = 2; symbol = "circle"; }
        "break"
      ];
    };
  };
}
