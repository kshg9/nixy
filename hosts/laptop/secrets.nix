{ config, lib, ... }:

let
  secretsFile = ../../secrets/secrets.yaml;
  hasSecretsFile = builtins.pathExists secretsFile;
in
{
  sops = {
    age.keyFile = "/persist/etc/sops/age/keys.txt";
    defaultSopsFile = lib.mkIf hasSecretsFile secretsFile;
  };

  sops.secrets = lib.mkIf hasSecretsFile {
    "ssh/id_ed25519_github" = {
      path = "/home/ksh/.ssh/id_ed25519_github";
      owner = "ksh";
      mode = "0600";
    };

    "ssh/id_ed25519_github.pub" = {
      path = "/home/ksh/.ssh/id_ed25519_github.pub";
      owner = "ksh";
      mode = "0644";
    };

    "demo/message" = {
      owner = "ksh";
      mode = "0400";
    };
  };

  systemd.tmpfiles.rules = [
    "d /persist/etc/sops/age 0700 root root -"
    "d /home/ksh/.ssh 0700 ksh users -"
  ];
}
