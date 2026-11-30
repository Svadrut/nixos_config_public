{
  inputs,
  pkgs,
  username,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/backup.nix
    ../../modules/desktop.nix
    ../../modules/media.nix
    ../../modules/packages.nix
    ../../modules/samba.nix
    ../../modules/zfs.nix
  ];

  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 15;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  networking = {
    hostName = "rugs";
    hostId = "00112233";
    networkmanager.enable = true;
    enableIPv6 = false;
  };

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "media"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJTp5lL8JJzFrSbX3zjVEY8K0NXa64/IUZL8U+6ZcT0Z svadrut@svadruts-air.lan"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIC83/py01YxIdi+o/yGN4pKR4GtLOYz3YLDNhzA98nP svadrut@gmail.com"
    ];
  };

  programs.zsh.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.tailscale.enable = true;
  virtualisation.docker.enable = true;

  system.autoUpgrade = {
    enable = true;
    flake = inputs.self.outPath;
    flags = [
      "--update-input"
      "nixpkgs"
      "--no-write-lock-file"
      "-L"
    ];
    dates = "04:00";
    randomizedDelaySec = "15min";
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "24.11";
}
