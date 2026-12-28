{ pkgs, ...}:

{
  home.username = "lukas";
  home.homeDirectory = "/home/lukas";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [ 
    fzf
    affinity-v3
    _1password-cli
    _1password-gui
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "Lukas N";
      user.email = "niederbergerlukas@gmail.com";
      init.defaultBranch = "main";
    };
  };
}
