{ config, lib, pkgs, ... }:

let 
  options = import ../../options.nix;
  inherit (options) smbMounts; # Import list of SMB mounts
in 
lib.mkIf (smbMounts != []) {
  # Use sops-nix templates to create credential files
  sops.templates = lib.mkMerge (map (mount: let
    credName = "smb-${builtins.replaceStrings ["/"] ["-"] mount.smbMountPoint}";
  in {
    "${credName}" = {
      content = ''
        username=${mount.smbUser}
        password=${config.sops.placeholder.${mount.smbPassSecret}}
      '';
      owner = "root";
      mode = "0600";
    };
  }) smbMounts);

  fileSystems = lib.mkMerge (map (mount: let
    credName = "smb-${builtins.replaceStrings ["/"] ["-"] mount.smbMountPoint}";
  in {
    "${mount.smbMountPoint}" = {
      device = mount.smbDevice;
      fsType = "cifs";
      options = [
        "credentials=${config.sops.templates."${credName}".path}"
        "_netdev"
        "x-systemd.after=sops-nix.service"
        "uid=1000"
        "gid=100"
        "rw"
        "vers=3.1.1"
        "noserverino"
        "actimeo=0"
        "soft"
        "echo_interval=30" # Keep-alive check every 30 seconds
      ];
    };
  }) smbMounts);
}

