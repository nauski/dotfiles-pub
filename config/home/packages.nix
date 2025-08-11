{ pkgs, config, username, inputs, ... }:

let 
  ai = inputs."nix-ai-tools";
  inherit (import ../../options.nix) 
    browser wallpaperDir wallpaperGit flakeDir;
in {
  # Install Packages For The User
  home.packages = with pkgs; [
    firefox chromium discord libvirt swww grim slurp file-roller
    swaynotificationcenter rofi-wayland imv transmission_4-gtk mpv
    gimp obs-studio rustup audacity 
    pavucontrol tree
    font-awesome spotify swayidle neovide element-desktop zoom-us openvpn signal-desktop pass pamixer
    imagemagick lazygit vagrant whois dnsutils ollama libreoffice ldapvi k9s kubectl apache-directory-studio
    simple-scan iperf vlc vivaldi vivaldi-ffmpeg-codecs calc ethtool wireshark inkscape 
    inputs.lazyvim-nixvim.packages.x86_64-linux.nvim yazi thunderbird wezterm atuin bitwarden-cli 
    evolution sops bat zk zettlr rclone postman img2pdf poppler_utils chromedriver wev restic yq
    ffmpeg opentofu gnome-multi-writer direnv jq talosctl kubernetes-helm kubectx yamllint 
    handbrake azure-cli awscli2 yubikey-manager filezilla ntfs3g docker-compose fluxcd android-studio
    blender nix-output-monitor hardinfo2 rdfind rmlint ghostscript age dysk cliphist aspellDicts.en
    pkgs.nerd-fonts.jetbrains-mono claude-code
    # Import Scripts
    (import ./../scripts/emopicker9000.nix { inherit pkgs; })
    (import ./../scripts/waybar/waybar-task.nix { inherit pkgs; })
    (import ./../scripts/waybar/waybar-rss.nix { inherit pkgs; })
    (import ./../scripts/squirtle.nix { inherit pkgs; })
    (import ./../scripts/themechange.nix { inherit pkgs; inherit flakeDir; })
    (import ./../scripts/theme-selector.nix { inherit pkgs; })
    (import ./../scripts/nvidia-offload.nix { inherit pkgs; })
    (import ./../scripts/web-search.nix { inherit pkgs; })
    (import ./../scripts/rofi-launcher.nix { inherit pkgs; })
    (import ./../scripts/screenshootin.nix { inherit pkgs; })
    (import ./../scripts/list-hypr-bindings.nix { inherit pkgs; })
  ]
    ++ (with ai.packages.${pkgs.system}; [
      crush
    ]);

  programs.gh.enable = true;
}
