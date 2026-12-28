{ config, pkgs, lib, ... }:

{

  options = {
    gaming.gamemode.enable = lib.mkEnableOption "Allow the Gamer Spice to flow.";
  };

  config = lib.mkIf config.gaming.gamemode.enable {
    programs.gamemode.enable = true;
  };
}
