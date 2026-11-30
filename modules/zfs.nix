{
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs = {
    forceImportRoot = false;
    extraPools = ["main-pool"];
    requestEncryptionCredentials = false;
  };

  services.sanoid = {
    enable = true;
    interval = "hourly";
    templates.default = {
      autosnap = true;
      autoprune = true;
      hourly = 48;
      daily = 30;
      monthly = 12;
      yearly = 0;
    };
    datasets = {
      "main-pool/main-share".useTemplate = [ "default" ];
      "main-pool/main-share/vault".useTemplate = [ "default" ];
    };
  };
}
