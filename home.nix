{
  pkgs,
  lib,
  ...
}: {
  home.username = "lukas";
  home.homeDirectory = "/home/lukas";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    fzf
    affinity-v3
    _1password-cli
    _1password-gui
    yubikey-manager
    nerd-fonts.jetbrains-mono
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = ["JetBrains Mono Nerd Font" "DejaVu Sans Mono"];
      sansSerif = ["Liberation Sans"];
      serif = ["Liberation Serif"];
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "ls -lah";
      update = "sudo nixos-rebuild switch --flake ~/nixos-config";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
    history.path = "$HOME/.zsh_history";
    history.ignorePatterns = ["rm *" "cp *" "ls *"];
  };

  programs.starship = {
    enable = true;
    enableInteractive = true;
    settings = {
      add_newline = true;
      command_timeout = 1300;
      scan_timeout = 50;
      format = "$all$nix_shell$git_branch$git_commit$git_state$git_status\n$username$hostname$directory";
      character = {
        success_symbol = "[➜](bold green) ";
        error_symbol = "[✗](bold red) ";
      };
    };
  };

  programs.nix-your-shell = {
    enable = true;

    enableZshIntegration = true;

    nix-output-monitor.enable = true;
  };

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

  home.activation.allowGtkSshAskpass = lib.hm.dag.entryAfter ["writeBoundary"] ''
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
