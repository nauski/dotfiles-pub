{ pkgs, config, lib, ... }:

let inherit (import ../../options.nix) zsa; in
lib.mkIf (zsa == true) {
  hardware.keyboard.zsa.enable = true;
}
