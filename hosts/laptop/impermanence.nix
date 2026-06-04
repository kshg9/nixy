{ lib, ... }:

{
  boot.initrd.systemd.enable = true;
  boot.initrd.systemd.services.rollback-root = {
    description = "Rollback Btrfs root subvolume to a blank snapshot";
    wantedBy = [ "initrd.target" ];
    after = [ "systemd-cryptsetup@cryptroot.service" ];
    before = [ "sysroot.mount" ];
    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";
    script = ''
      mkdir -p /btrfs-root
      mount -o subvol=/ /dev/mapper/cryptroot /btrfs-root

      if [[ -e /btrfs-root/root ]]; then
        mkdir -p /btrfs-root/old_roots
        timestamp=$(date --date="@$(stat -c %Y /btrfs-root/root)" "+%Y-%m-%d_%H:%M:%S")
        mv /btrfs-root/root "/btrfs-root/old_roots/$timestamp"
      fi

      btrfs subvolume snapshot /btrfs-root/root-blank /btrfs-root/root
      umount /btrfs-root
    '';
  };

  fileSystems."/persist".neededForBoot = true;
  fileSystems."/var/log".neededForBoot = true;

  environment.persistence."/persist" = {
    hideMounts = true;
    directories = [
      "/etc/NetworkManager/system-connections"
      "/var/lib/bluetooth"
      "/var/lib/nixos"
      "/var/lib/systemd/coredump"
    ];
    files = [
      "/etc/machine-id"
      "/etc/ssh/ssh_host_ed25519_key"
      "/etc/ssh/ssh_host_ed25519_key.pub"
      "/etc/ssh/ssh_host_rsa_key"
      "/etc/ssh/ssh_host_rsa_key.pub"
      "/etc/shadow"
    ];
  };
}
