{
  flake.modules.homeManager.workstation = { pkgs, ... }: {
    home.packages = with pkgs; [ _1password-cli _1password-gui ];
  };
}
