{ inputs, ... }: {
  flake.overlays.affinity = inputs.affinity-nix.overlays.default;
  flake.modules.homeManager.lukas = { pkgs, ... }: {
    home.packages = [ pkgs.affinity-v3 ];
  };
}
