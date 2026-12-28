{ config, lib, pkgs, ... }:

{
  options = {
    desktop.plm.enable = lib.mkEnableOption "Use the Plasma Login Manager.";
  };

  config = lib.mkIf config.desktop.plm.enable {
    services.displayManager.plasma-login-manager = {
      enable = true;
    };
  };
}
