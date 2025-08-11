{ config, pkgs, lib, username, ... }:

let 
  inherit ( import ../../options.nix ) username;
in
{
  environment.persistence."/nix/persist" = {
    hideMounts = true;
    directories = [
      "/var/log"
      "/var/lib/bluetooth"
      "/var/lib/nixos"
      "/var/lib/systemd/coredump"
      "/etc/NetworkManager/system-connections"
    ];
    files = [
      # "/etc/machine-id"
    ];
    users.${username} = {
      directories = [
	"Downloads"
	"Music"
	"Documents"
	"Pictures"
        "Videos"
        ".dotfiles"
	".local/share/sddm"
	".mozilla"
        ".password-store"
        ".gnupg"
	".cache"
	".ssh"
	".config/discord"
	".config/obs-studio"
        ".scripts"
	".steam"
      ];
      files = [
      ];
    };
  };
}
