{ config, pkgs, lib, ... }:

{

  options = {
    gaming.steam.enable = lib.mkEnableOption "Enable Steam.";
  };

  config = lib.mkIf config.gaming.steam.enable {
    system-services.flatpak.enable = true;
    programs.steam = {
      enable = true;
      # pkgs.steam-unwrapped isn't working due to some "anonymous lambda"
      # thing. I don't know why it's doing that, so I'll just enable flatpak
      # before I do anything rash and see if that works.
      # package = pkgs.steam-unwrapped;
    };
  };
}
