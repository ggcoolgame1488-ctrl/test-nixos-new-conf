{
  description = "NixOS configuration for ilusha / COLORFUL P15 24";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    minegrub-world-sel-theme = {
      url = "github:Lxtharia/minegrub-world-sel-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    colorful-p15-driver = {
      url = "gitlab:commown/tuxedo-drivers/4e1fb3a8897708676ba76603f15e20ce7e9ad5fe";
      flake = false;
    };

    colorful-p15 = {
      url = "github:JAmanOG/colorful-p15-keyboard-backlight";
      flake = false;
    };

    tg-ws-proxy = {
      url = "github:pialtor/tg-ws-proxy-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # --- CachyOS kernel ---
    # Ветка `release` содержит только те ядра, которые уже собраны в бинарном кэше.
    # Не переопределяй его `nixpkgs`, иначе будут промахи по кэшу.
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs = { self, nixpkgs, home-manager, minegrub-world-sel-theme, colorful-p15-driver, colorful-p15, tg-ws-proxy, nix-cachyos-kernel, ... }:
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit colorful-p15-driver colorful-p15 tg-ws-proxy;
      };

      modules = [
        # Замена устаревшего `system = "x86_64-linux"` (убирает warning)
        { nixpkgs.hostPlatform = "x86_64-linux"; }

        # Ядра появятся как `pkgs.cachyosKernels.*`
        # `overlays.pinned` гарантирует, что ревизия совпадает с той, под которую собран кэш
        { nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ]; }

        ./configuration.nix
        minegrub-world-sel-theme.nixosModules.default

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
