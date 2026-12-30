{
  flake.modules.nixos.workstation.users.users.lukas = {
    isNormalUser = true;
    description = "Lukas";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  flake.modules.homeManager.lukas.home = {
    username = "lukas";
    homeDirectory = "/home/lukas";
    stateVersion = "26.11";
  };
}
