{ pkgs, lib, config, ... }:

{
  imports = [
    ./plm.nix
    ./sddm.nix
  ];
  options = {
    desktop.plasma.enable = lib.mkEnableOption "Enable KDE Plasma.";
  };

  config = lib.mkIf config.desktop.plasma.enable {
    services.xserver.enable = true;
    services.desktopManager.plasma6.enable = true;
  };
}
