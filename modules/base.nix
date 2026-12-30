{
  flake.modules.nixos.base = { pkgs, ... }: {
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    environment.systemPackages = with pkgs; [ vim wget ];
    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };
  };
}
