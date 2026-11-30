{
  lib,
  pkgs,
  username,
  ...
}:

{
  users.groups.media = { };

  services.jellyfin = {
    enable = true;
    openFirewall = true;
    group = "media";
  };

  services.immich = {
    enable = true;
    openFirewall = true;
    host = "0.0.0.0";
    mediaLocation = "/main-pool/main-share/media/images";
  };

  systemd.services.jellyfin.serviceConfig.UMask = lib.mkForce "0002";

  systemd.tmpfiles.rules = [
    "d /main-pool/main-share 2775 ${username} media - -"
    "d /main-pool/main-share/media 2775 ${username} media - -"
  ];

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-compute-runtime
      vpl-gpu-rt
    ];
  };
}
