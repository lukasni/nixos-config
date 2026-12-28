{ pkgs, lib, ...}:

{
  home.username = "lukas";
  home.homeDirectory = "/home/lukas";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [ 
    fzf
    affinity-v3
    _1password-cli
    _1password-gui
    yubikey-manager
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "Lukas N";
      user.email = "niederbergerlukas@gmail.com";
      init.defaultBranch = "main";
    };

    signing = {
      format = "ssh";
      key = "/home/lukas/.ssh/id_ed25519_sk_rk";
      signByDefault = true;
    };
  };

  programs.gh = {
    enable = true;

    settings = {
      git_protocol = "ssh";
      editor = "nvim";
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "github.com" = {
        User = "git";
      };

      "*" = {
        IdentityFile = "~/.ssh/id_ed25519_sk_rk";
        IdentitiesOnly = true;
        AddKeysToAgent = "yes";
      };
    };
  };

  # Desktop entry for SSH askpass shortcut inhibition permissions
  xdg.desktopEntries.gtk-ssh-askpass = {
    name = "SSH Authentication";
    comment = "OpenSSH password and security key prompt";
    exec = "${pkgs.openssh-askpass}/libexec/gtk-ssh-askpass";
    icon = "dialog-password";
    terminal = false;
    noDisplay = true;

    settings = {
      StartupWMClass = "gtk-ssh-askpass";
    };
  };

  home.activation.allowGtkSshAskpass =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ -S "/run/user/$(id -u)/bus" ]; then
        run ${pkgs.systemd}/bin/busctl --user call \
          org.freedesktop.impl.portal.PermissionStore \
          /org/freedesktop/impl/portal/PermissionStore \
          org.freedesktop.impl.portal.PermissionStore \
          SetPermission sbssas gnome true shortcuts-inhibitor \
          gtk-ssh-askpass.desktop 1 GRANTED
      fi
    '';
}
