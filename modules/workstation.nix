{
  flake.modules.nixos.workstation = { pkgs, ... }: {
    time.timeZone = "America/Vancouver";
    i18n.defaultLocale = "en_CA.UTF-8";
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    environment.systemPackages = with pkgs; [ vim wget ];
    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };
  };
}
