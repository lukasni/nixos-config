{
  flake.modules.homeManager.workstation = { pkgs, ... }: {
    home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    fonts.fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "JetBrains Mono Nerd Font" "DejaVu Sans Mono" ];
        sansSerif = [ "Liberation Sans" ];
        serif = [ "Liberation Serif" ];
      };
    };
  };
}
