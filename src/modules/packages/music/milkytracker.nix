{ config, lib, pkgs-unstable, pkgs, ... }:

{
  options = {
    music.milkytracker.enable = lib.mkEnableOption "Enable MilkyTracker.";
  };

  config = lib.mkIf config.music.milkytracker.enable {
    users.users.pines.packages = with pkgs-unstable; [ 
      milkytracker
    ];

  };
}
