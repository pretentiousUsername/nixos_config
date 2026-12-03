{ config, lib, pkgs, ... }:

{
  options = {
    development.faust.enable = lib.mkEnableOption "Enable the FAUST language.";
  };

  config = lib.mkIf config.development.faust.enable {
    environment.systemPackages = with pkgs; [
      faust
      faust2sc
    ];
  };
}
