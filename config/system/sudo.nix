{ config, lib, pkgs, username, ... }:

{
  # Allow passwordless sudo for nixos-rebuild commands
  security.sudo.extraRules = [
    {
      users = [ username ];
      commands = [
        {
          command = "${pkgs.nixos-rebuild}/bin/nixos-rebuild";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}