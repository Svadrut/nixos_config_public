{ username, ... }:

{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    settings.publish = {
      disable-publishing = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
    };
  };

  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "rugs";
        "netbios name" = "rugs";
        "security" = "user";
        "guest account" = "nobody";
        "map to guest" = "bad user";
        "vfs objects" = "catia fruit streams_xattr";
        "fruit:metadata" = "stream";
        "fruit:model" = "MacSamba";
        "fruit:nfs_aces" = "no";
        "fruit:posix_rename" = "yes";
        "fruit:veto_appledouble" = "no";
        "fruit:wipe_intentionally_left_blank_rfork" = "yes";
        "fruit:delete_empty_adfiles" = "yes";
      };
      timemachine = {
        "path" = "/main-pool/timemachine";
        "read only" = "no";
        "guest ok" = "no";
        "force user" = username;
        "force group" = "users";
        "fruit:time machine" = "yes";
        "fruit:time machine max size" = "1T";
      };
      rugs = {
        "path" = "/main-pool/main-share";
        "read only" = "no";
        "guest ok" = "no";
        "force user" = username;
        "force group" = "users";
        "create mask" = "0666";
        "force create mode" = "0666";
        "directory mask" = "0777";
        "force directory mode" = "0777";
        "veto files" = "/vault/";
      };
      vault = {
        "path" = "/main-pool/main-share/vault";
        "valid users" = "vault";
        "force user" = "vault";
        "force group" = "vault";
        "read only" = "no";
        "guest ok" = "no";
        "smb encrypt" = "required";
        "create mask" = "0600";
        "directory mask" = "0700";
      };
    };
  };

  users.users.vault = {
    isSystemUser = true;
    group = "vault";
  };
  users.groups.vault = { };
}
