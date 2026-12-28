{ config, pkgs, lib, ... }:

{
  options = {
    system-hardware.nvidia = {
      enable = lib.mkEnableOption "Enable nvidia drivers.";
      proprietary = lib.mkEnableOption "Use proprietary-ish kernel modules instead of the fully libre nouveau drivers.";
      branch = lib.mkOption {
        default = "stable";
        type = lib.types.str;
        description = "Choose the branch for the nvidia drivers.";
      };
      power-management = lib.mkEnableOption "Choose whether or not there should be power management.";
    };
  };

  config = lib.mkIf config.system-hardware.nvidia.enable {
    nixpkgs.config.allowUnfreePackages = [
      "nvidia-x11"
      "nvidia-settings"
    ];

    hardware = {
      graphics.enable = true;
      nvidia = {
        open = ! config.system-hardware.nvidia.proprietary;
        branch = config.system-hardware.nvidia.branch;
        modesetting.enable = true;
      };
    };

    services.xserver.videoDrivers = [ "nvidia" ];
  };
}
