{
  flake.modules.homeManager.lukas = { pkgs, ... }: {
    programs.vscode = {
      enable = true;
      package = pkgs.unstable.vscode;
    };
  };
}
