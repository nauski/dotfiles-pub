{ pkgs, config, ... }:

{
  imports = [
    # Enable &/ Configure Programs
    ./alacritty.nix
    ./atuin.nix
    ./bash.nix
#    ./git.nix
    ./gtk-qt.nix
    ./hyprland.nix
    ./kdenlive.nix
    ./kitty.nix
    ./neofetch.nix
#    ./neovim.nix
    ./packages.nix
    ./rofi.nix
    ./waybar.nix
    ./wlogout.nix
    ./swappy.nix
    ./swaync.nix
    ./wezterm.nix
    ./zsh.nix
    ./tmux.nix
    ./starship.nix

    # Place Home Files Like Pictures
    ./files.nix
    ./zk.nix
  ];
}
