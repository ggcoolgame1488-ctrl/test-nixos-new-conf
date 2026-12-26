{ config, pkgs, lib, ... }:

{
  home.stateVersion = "26.05";

  imports = [
    ../noctalia
    ./fish.nix
    ./user-packages.nix
    ./kitty.nix
    ./niri.nix
    ./fastfetch.nix
    ./noctalia-kbdlight.nix
  ];

  home.username = "ilusha";
  home.homeDirectory = "/home/ilusha";

  home.sessionVariables = {
    EDITOR = "micro";
  };

  home.shellAliases = {
    ff = "clear && fastfetch";
    sf = "clear && spinfetch";
    ll = "eza -la";
    la = "eza -a";
    lt = "eza --tree";
  };

  programs.home-manager.enable = true;
}
