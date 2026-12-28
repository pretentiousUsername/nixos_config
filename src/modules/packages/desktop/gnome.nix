{ pkgs, lib, config, ... }:

{
  options = {
    desktop.plasma.enable = lib.mkEnableOption "Enable GNOME desktop.";

    config = lib.mkIf config.desktop.gnome.enable {
      services.desktopManager.gnome.enable = true;
    }
}
