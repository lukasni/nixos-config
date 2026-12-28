{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    affinity-nix.url = "github:mrshmllow/affinity-nix";
  };

  outputs = inputs: 
    let
      system = "x86_64-linux";
      
      overlays = [
        inputs.affinity-nix.overlays.default
      ];
    in
    {
    nixosConfigurations.lukas-p43s-nixos = inputs.nixpkgs.lib.nixosSystem {
      inherit system;

      modules = [
        ./configuration.nix
	inputs.home-manager.nixosModules.home-manager
	{
          nixpkgs.overlays = overlays;

	  home-manager.useGlobalPkgs = true;
	  home-manager.useUserPackages = true;

	  home-manager.users.lukas = import ./home.nix;
	}
      ];
    };

    homeConfigurations.lukas = inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = import inputs.nixpkgs {
        inherit system overlays;
        config.allowUnfree = true;
      };

      modules = [ ./home.nix ];
    };
  };
}
