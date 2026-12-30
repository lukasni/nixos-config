{ inputs, config, ... }:
let
  system = "x86_64-linux";
  host = "lukas-p43s-nixos";
  overlays = builtins.attrValues config.flake.overlays;
  home = config.flake.modules.homeManager.lukas;
in {
  flake.nixosConfigurations.${host} = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    modules = [
      ../../hosts/p43s/hardware-configuration.nix
      inputs.home-manager.nixosModules.home-manager
      config.flake.modules.nixos.base
      config.flake.modules.nixos.workstation
      config.flake.modules.nixos.lukas
      {
        networking.hostName = host;
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        networking.wireless.enable = true;
        networking.networkmanager.enable = true;
        system.stateVersion = "26.11";
        nixpkgs.overlays = overlays;
        nixpkgs.config.allowUnfree = true;
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          users.lukas.imports = [
            home
            config.flake.modules.homeManager.workstation
          ];
        };
      }
    ];
  };
}
