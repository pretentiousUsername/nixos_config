{ config, lib, pkgs, ... }:

{
  options = {
    desktop.sddm.enable = lib.mkEnableOption "Use LightDM.";
  };

  config = lib.mkIf config.desktop.sddm.enable {
    services.xserver.displayManager.sddm = {
      enable = true;
    };
  };
}
