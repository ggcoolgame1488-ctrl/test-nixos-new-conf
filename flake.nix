{
  description = "NixOS configuration for ilusha / COLORFUL P15 24";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    noctalia = {
      url = "github:noctalia-dev/noctalia/v5.8.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    minegrub-world-sel-theme = {
      url = "github:Lxtharia/minegrub-world-sel-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    colorful-p15 = {
      url = "github:JAmanOG/colorful-p15-keyboard-backlight";
      flake = false;
    };

    zapret-rust = {
      url = "github:Sergeydigl3/zapret-discord-youtube-rust";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    tg-ws-proxy = {
      url = "github:pialtor/tg-ws-proxy-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # --- Spinfetch (крутящийся 3D-фетч на Rust) ---
    spinfetch = {
      url = "github:zsertok890-stack/spinfetch";
      flake = false;
    };

    # --- CachyOS kernel ---
    # Ветка `release` содержит только те ядра, которые уже собраны в бинарном кэше.
    # Не переопределяй его `nixpkgs`, иначе будут промахи по кэшу.
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs = { self, nixpkgs, noctalia, home-manager, minegrub-world-sel-theme, colorful-p15, tg-ws-proxy, nix-cachyos-kernel, spinfetch, zapret-rust, ... }:
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit colorful-p15 tg-ws-proxy;
      };

      modules = [
        # Замена устаревшего `system = "x86_64-linux"` (убирает warning)
        { nixpkgs.hostPlatform = "x86_64-linux"; }

        # Ядра появятся как `pkgs.cachyosKernels.*`
        # `overlays.pinned` гарантирует, что ревизия совпадает с той, под которую собран кэш
        # Второй overlay добавляет `pkgs.spinfetch` из исходников с GitHub
        {
          nixpkgs.overlays = [
            nix-cachyos-kernel.overlays.pinned
            noctalia.overlays.default
            (final: prev: {
              spinfetch = final.callPackage ./packages/spinfetch.nix { src = spinfetch; };
            })
          ];
        }

        ./configuration.nix
        minegrub-world-sel-theme.nixosModules.default
        zapret-rust.nixosModules.zapret-rust
        
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.ilusha = import ./home/home.nix;
        }
      ];
    };
  };
}
