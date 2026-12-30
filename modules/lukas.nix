{
  flake.modules.nixos.lukas = {
    time.timeZone = "America/Vancouver";
    i18n.defaultLocale = "en_CA.UTF-8";
    users.users.lukas = {
      isNormalUser = true;
      description = "Lukas";
      extraGroups = [ "networkmanager" "wheel" ];
    };
  };

  flake.modules.homeManager.lukas.home = {
    username = "lukas";
    homeDirectory = "/home/lukas";
    stateVersion = "26.11";
  };
}
