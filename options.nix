
let
  # THINGS YOU NEED TO CHANGE
  username = "username";
  hostname = "nixos";
  userHome = "/home/${username}";
  flakeDir = "${userHome}/.dotfiles";
  waybarStyle = "simplebar"; # simplebar, slickbar, or default
in {
  # User Variables
  username = "username";
  hostname = "nixos";
  gitUsername = "first last";
  gitEmail = "example@example.com";
  theme = "catppuccin-mocha";
  slickbar = if waybarStyle == "slickbar" then true else false;
  simplebar = if waybarStyle == "simplebar" then true else false;
  bar-number = true; # Enable / Disable Workspace Numbers In Waybar
  borderAnim = true;
  browser = "firefox";
  wallpaperDir = "${userHome}/Pictures/Wallpapers";
  screenshotDir = "${userHome}/Pictures/Screenshots";
  flakeDir = "${flakeDir}";
  flakePrev = "${userHome}/.dotfiles-previous";
  flakeBackup = "${userHome}/.dotfiles-backup";
  terminal = "kitty"; # This sets the terminal that is used by the hyprland terminal keybinding

  # System Settings
  clock24h = true;
  theLocale = "en_US.UTF-8";
  theKBDLayout = "fi";
  theSecondKBDLayout = "de";
  theKBDVariant = "";
  theLCVariables = "en_US.UTF-8";
  theTimezone = "Europe/Helsinki";
  theShell = "bash"; # Possible options: bash, zsh
  theKernel = "latest"; # Possible options: default, latest, lqx, xanmod, zen
  sdl-videodriver = "x11"; # Either x11 or wayland ONLY. Games might require x11 set here
  # For Hybrid Systems intel-nvidia
  # Should Be Used As gpuType
  cpuType = "amd";
  gpuType = "amd";

  # Nvidia Hybrid Devices
  # ONLY NEEDED FOR HYBRID
  # SYSTEMS! 
  # intel-bus-id = "PCI:0:2:0";
  # nvidia-bus-id = "PCI:14:0:0";

  # Enable / Setup NFS
  nfs = false;
  nfsMountPoint = "/mnt/work";
  nfsDevice = "192.168.0.200:/mnt/Standard/NFS";

smbMounts = [
{
  smbUser = "example";
  smbPassSecret = "smb_pass"; # Uses the shared password
  smbMountPoint = "/mnt/slow-multimedia";
  smbDevice = "//192.168.0.200/Multimedia";
  }
  {
  smbUser = "example";
  smbPassSecret = "smb_pass"; # Uses the shared password
  smbMountPoint = "/mnt/slow-Temp";
  smbDevice = "//192.168.0.200/Temp";
  }
  {
  smbUser = "example";
  smbPassSecret = "smb_pass"; # Uses the shared password
  smbMountPoint = "/mnt/slow-backup";
  smbDevice = "//192.168.0.200/backup";
  }
  {
  smbUser = "juha";
  smbPassSecret = "smb_pass"; # Same pass because of lazy and careless. Change this to a different secret name if needed
  smbMountPoint = "/mnt/work-projects";
  smbDevice = "//192.168.0.168/projects";
  }
  ];

  # NTP & HWClock Settings
  ntp = true;
  localHWClock = false;

  # Enable Printer & Scanner Support
  printer = true;

  # Enable Flatpak & Larger Programs
  distrobox = false;
  flatpak = true;
  kdenlive = true;
  blender = true;

  # Enable Support For
  # Logitech Devices
  logitech = true;

  # Enable Support For
  # ZSA Keyboards
  zsa = true;

  # Enable Terminals
  # If You Disable All You Get Kitty
  wezterm = false;
  alacritty = false;
  kitty = true;

  # Enable Python & PyCharm
  python = false;
  
  # Enable SyncThing
  syncthing = false;

}
