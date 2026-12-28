{ config, lib, pkgs, ... }:

{
  options = {
    desktop.sddm.enable = lib.mkEnableOption "Use SDDM.";
  };

  config = lib.mkIf config.desktop.sddm.enable {
    services.displayManager.sddm = {
      enable = true;
      package = pkgs.kdePackages.sddm;
    };
  };
}
