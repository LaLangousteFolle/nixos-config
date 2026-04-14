{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history.size = 10000;
    history.path = "$HOME/.zsh_history";
    history.ignoreAllDups = true;

    initContent = builtins.readFile ./zsh-init.sh;

    shellAliases = {
      edit = "sudo -E nvim -n";
      gitavail = "ssh-add $HOME/Documents/Важное/recovery_keys/GitHub/github_remote_keys/key";
      update = "sudo nixos-rebuild switch --flake /etc/nixos#nixos --upgrade";
      stop = "shutdown now";
      edconf = "sudo -E nvim /etc/nixos/configuration.nix";
      ezsh = "sudo -E nvim /etc/nixos/config/programs/zsh/default.nix";
      eprogs = "sudo -E nvim /etc/nixos/packages.nix";
      out = "loginctl terminate-user nono";  
      sysclean = "sudo nix-collect-garbage -d";
      connect-pi = "ssh admin@ssh.boykissershenanigans.org";
    };
    
    
    oh-my-zsh = {
        enable = true;
        plugins = [
          "git"                
        ];
        theme = "robbyrussell";
      };
    };

  home.sessionVariables = {
      hypr = "/etc/nixos/config/sessions/hyprland/";  
      programs = "/etc/nixos/config/programs";
    };

}
