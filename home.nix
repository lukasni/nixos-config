{ pkgs, ...}:

{
  home.username = "lukas";
  home.homeDirectory = "/home/lukas";
  home.stateVersion = "26.11";

  home.packages = [ pkgs.fzf ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "Lukas N";
      user.email = "niederbergerlukas@gmail.com";
      init.defaultBranch = "main";
    };
  };
}
