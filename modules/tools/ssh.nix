let
  askpass = pkgs: "${pkgs.openssh-askpass}/libexec/gtk-ssh-askpass";
in {
  flake.modules.nixos.workstation = { pkgs, ... }: {
    services.udev.packages = [ pkgs.yubikey-personalization ];
    services.gnome.gcr-ssh-agent.enable = false;
    programs.ssh = {
      startAgent = true;
      enableAskPassword = true;
      askPassword = askpass pkgs;
    };
  };

  flake.modules.homeManager.lukas = { pkgs, ... }: {
    home.packages = [ pkgs.yubikey-manager ];
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "github.com".User = "git";
        "*" = {
          IdentityFile = "~/.ssh/id_ed25519_sk_rk";
          IdentitiesOnly = true;
          AddKeysToAgent = "yes";
        };
      };
    };
  };

  flake.modules.homeManager.workstation = { pkgs, lib, ... }: {
    xdg.desktopEntries.gtk-ssh-askpass = {
      name = "SSH Authentication";
      comment = "OpenSSH password and security key prompt";
      exec = askpass pkgs;
      icon = "dialog-password";
      terminal = false;
      noDisplay = true;
      settings.StartupWMClass = "gtk-ssh-askpass";
    };

    home.activation.allowGtkSshAskpass = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ -S "/run/user/$(id -u)/bus" ]; then
        run ${pkgs.systemd}/bin/busctl --user call \
          org.freedesktop.impl.portal.PermissionStore \
          /org/freedesktop/impl/portal/PermissionStore \
          org.freedesktop.impl.portal.PermissionStore \
          SetPermission sbssas gnome true shortcuts-inhibitor \
          gtk-ssh-askpass.desktop 1 GRANTED
      fi
    '';
  };
}
