# config/system/amd-gpu.nix

{ pkgs, config, lib, ... }:

let
  # import your gpuType option (adjust the relative path if needed)
  inherit (import ../../options.nix) gpuType;
in
lib.mkIf (gpuType == "amd") {
  ####### Your existing AMD bits #######

  # Ensure ROCm HIP libs get a tmpfiles entry
  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
  ];

  # X11 support with the amdgpu driver
  services.xserver.enable      = true;
  services.xserver.videoDrivers = [ "amdgpu" ];

  # Vulkan/OpenGL packages for AMD
  hardware.graphics = {
    extraPackages   = [ pkgs.amdvlk ];
    extraPackages32 = [ pkgs.driversi686Linux.amdvlk ];
  };

  ####### New suspend/resume fixes #######

  # 1) Turn off runtime PM and PSR retries in the amdgpu driver
  boot.kernelParams = lib.mkOverride 10 [
    "amdgpu.runpm=0"
    "amdgpu.noretry_psr=1"
  ];

  # 2) On every resume, cycle DPMS off→on so Wayland/Hyprland redraws
  environment.etc."systemd/system-sleep/hypr-dpms.sh".text = ''
    #!/usr/bin/env bash
    case "$1" in
      pre)  ;;  # nothing before suspend
      post)
        # wait a moment for the GPU to settle
        sleep 1
        # turn outputs off and on again
        hyprctl dispatch dpms off
        hyprctl dispatch dpms on
        ;;
    esac
  '';
  environment.etc."systemd/system-sleep/hypr-dpms.sh".mode = "0755";
}

