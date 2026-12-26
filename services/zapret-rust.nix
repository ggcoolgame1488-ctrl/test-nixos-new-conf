{ config, pkgs, ... }:

{
  services.zapret-rust = {
    enable = true;
    interface = "any";
    strategy = "general.bat";
    backend = "nftables";
    gamefilterTcp = false;
    gamefilterUdp = true;
  };

  systemd.services.zapret-rust.wantedBy = [ "multi-user.target" ];
}
