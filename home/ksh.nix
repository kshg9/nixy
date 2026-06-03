{ pkgs, ... }:

{
  home.username = "ksh";
  home.homeDirectory = "/home/ksh";

  programs.git = {
    enable = true;
    settings = {
      user.name = "kshg9";
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        AddKeysToAgent = "no";
        ForwardAgent = "no";
        ServerAliveInterval = 0;
      };
      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/id_ed25519_github";
        IdentitiesOnly = true;
      };
    };
  };

  home.packages = with pkgs; [
    age
    sops
  ];

  home.stateVersion = "26.05";
}
