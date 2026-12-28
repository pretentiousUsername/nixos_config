{ config, lib, ... }:

{
  options = {
    system-services.flatpak.enable = lib.mkEnableOption "Enable flatpak---primarily for user namespaces.";
  };

  config = lib.mkIf config.system-services.audio.enable {
      services.flatpak.enable = true;
  };
}
