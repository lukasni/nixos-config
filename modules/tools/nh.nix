{
  flake.modules.homeManager.lukas = {pkgs, config, ...}: {
    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 7d --keep 5";
      flake = "${config.home.homeDirectory}/nixos-config";
    };
  };
}
