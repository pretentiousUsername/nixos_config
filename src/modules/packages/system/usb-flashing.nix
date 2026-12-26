{ config, pkgs, lib, ... }:

{
  options = {
    system-config.usb-flashing.enable = lib.mkEnableOption "Enable flashing to USB drives.";
  };

  config = lib.mkIf config.system-config.usb-flashing.enable {
    environment.systemPackages = with pkgs; [
      popsicle
    ];
  };
}
