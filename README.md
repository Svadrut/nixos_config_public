# nixos-config

NixOS flake for rugs, my home server. It runs Jellyfin, Immich, and a Samba share. ZFS snapshots are handled by sanoid, with a separate encrypted dataset for the vault share. My setup includes weekly encrypted ZFS backups to S3 Deep Archive.

The aliases that I have for rebuilding and updating the flake expect the repo at `~/nixos-config`.

```sh
sudo nixos-rebuild switch --flake ~/nixos-config#rugs
```
