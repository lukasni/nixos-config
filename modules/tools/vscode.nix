{ inputs, ... }: {
  #flake.overlays.nix-vscode-extensions = inputs.nix-vscode-extensions.overlays.default;
  flake.modules.homeManager.lukas = { pkgs, ... }: 
    let
      extensions = inputs.nix-vscode-extensions.extensions.${pkgs.system};
    in
  {
    programs.vscode = {
      enable = true;
      package = pkgs.unstable.vscode;

      profiles.default = {
        extensions = [
          extensions.vscode-marketplace.jnoortheen.nix-ide
        ];
      };
    };
  };
}
