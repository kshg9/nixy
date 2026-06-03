# nixos-anywhere + disko test

This is a test flake for installing this machine with:

- `/boot` as a 2G EFI system partition
- LUKS2 passphrase encryption on the remaining disk
- Btrfs subvolumes for `/`, `/home`, `/nix`, `/persist`, `/var/log`, and `/swap`
- root rollback from a readonly `root-blank` snapshot during initrd
- a 20G Btrfs swapfile inside the encrypted container

The disk is currently set to:

```text
/dev/nvme0n1
```

That is the same disk shown by `lsblk` as the currently mounted system disk. Running the install against it will wipe the current install.

## Evaluate locally

```sh
nix flake check
```

## Dry-build the system closure

```sh
nix build .#nixosConfigurations.laptop.config.system.build.toplevel
```

## Install from another booted environment

Boot the target machine into the NixOS installer or another reachable Linux environment with SSH enabled, then run from this directory:

```sh
nix run github:nix-community/nixos-anywhere -- --flake .#laptop root@TARGET_HOST
```

Replace `TARGET_HOST` with the target machine's IP address or hostname.

Do not run this against the currently booted system unless you are intentionally reinstalling and have backups.
