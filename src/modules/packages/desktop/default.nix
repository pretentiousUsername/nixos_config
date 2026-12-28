{ config, lib, ... }:

{
  imports = [
    ./misc.nix
    ./i3.nix
    ./kde.nix
  ];
  
  desktop = {
    xserver.enable = lib.mkDefault false;
    lightdm.enable = lib.mkDefault false;
    sddm.enable = lib.mkDefault false;
    plm.enable = lib.mkDefault false;
    wal.enable = lib.mkDefault false;
    i3.enable = lib.mkDefault false;
    plasma.enable = lib.mkDefault false;
    misc.enable = lib.mkDefault true;
  };
}
