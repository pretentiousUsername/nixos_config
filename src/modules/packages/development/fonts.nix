{ config, lib, pkgs, ... }:

{
  options = {
    development.fonts.enable = lib.mkEnableOption "Enable font editing.";
  };

  config = lib.mkIf config.development.fonts.enable {
    users.users.pines.packages = with pkgs; [
      fontforge
    ];
  };
}
