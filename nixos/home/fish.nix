{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;

    interactiveShellInit = "starship init fish | source";

    functions.fish_greeting = "clear; fastfetch";
  };
}
