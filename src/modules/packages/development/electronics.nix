{ config, lib, pkgs, ... }:

{
  options = {
    development.electronics.enable = lib.mkEnableOption "Enable CAD.";
  };

  config = lib.mkIf config.development.electronics.enable {
    users.users.pines.packages = with pkgs; [
      kicad
      qucs-s
    ];
  };
}
