{
  flake.modules.nixos.workstation.programs.git = {
    enable = true;
    config.init.defaultBranch = "main";
  };
  flake.modules.homeManager.lukas = { config, ... }: {
    programs = {
      git = {
        enable = true;
        settings = {
          user.name = "Lukas N";
          user.email = "niederbergerlukas@gmail.com";
          init.defaultBranch = "main";
        };
        signing = {
          format = "ssh";
          key = "${config.home.homeDirectory}/.ssh/id_ed25519_sk_rk";
          signByDefault = true;
        };
      };
      gh = {
        enable = true;
        settings = {
          git_protocol = "ssh";
          editor = "nvim";
        };
      };
    };
  };
}
