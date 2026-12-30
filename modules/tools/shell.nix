{
  flake.modules.nixos.lukas = { pkgs, ... }: {
    programs.zsh.enable = true;
    users.users.lukas.shell = pkgs.zsh;
  };

  flake.modules.homeManager.lukas = { pkgs, ... }: {
    home.packages = [ pkgs.fzf ];
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {
        ll = "ls -lah";
      };
      history = {
        size = 10000;
        ignoreAllDups = true;
        path = "$HOME/.zsh_history";
        ignorePatterns = [ "rm *" "cp *" "ls *" ];
      };
    };
    programs.nix-your-shell = {
      enable = true;
      enableZshIntegration = true;
      nix-output-monitor.enable = true;
    };
  };
}
