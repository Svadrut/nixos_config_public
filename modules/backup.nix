{ config, pkgs, ... }:

let
  backup = pkgs.writeShellApplication {
    name = "zfs-backup";
    runtimeInputs = [
      config.boot.zfs.package
      config.services.postgresql.package
      pkgs.age
      pkgs.awscli2
      pkgs.gawk
      pkgs.util-linux
    ];
    text = ''
      state=/var/lib/zfs-backup

      runuser -u postgres -- pg_dump -Fc immich > /main-pool/main-share/immich.pgdump

      for dataset in main-pool/main-share/vault main-pool/main-share; do
        name=''${dataset//\//_}
        snapshot="$dataset@backup-$(date -u +%Y%m%dT%H%M%SZ)"
        last=$(cat "$state/$name" 2>/dev/null || true)
        base=()
        if [ -n "$last" ]; then
          base=(-i "$last")
        fi

        zfs snapshot "$snapshot"
        size=$(zfs send -nPw "''${base[@]}" "$snapshot" | awk '$1 == "size" { print $2 }')

        zfs send -w "''${base[@]}" "$snapshot" \
          | age -r "$AGE_RECIPIENT" \
          | aws s3 cp - "s3://$BUCKET/$name/''${snapshot#*@}.zfs.age" \
              --storage-class DEEP_ARCHIVE --expected-size "$size"

        echo "$snapshot" > "$state/$name"
        if [ -n "$last" ]; then
          zfs destroy "$last"
        fi
      done
    '';
  };
in
{
  environment.systemPackages = [ backup ];

  systemd.services.zfs-backup = {
    description = "Encrypted ZFS backup to S3";
    wants = [ "network-online.target" ];
    after = [
      "network-online.target"
      "postgresql.service"
    ];
    startAt = "Sun 04:00";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${backup}/bin/zfs-backup";
      EnvironmentFile = "/etc/zfs-backup.env";
      StateDirectory = "zfs-backup";
    };
  };
}
