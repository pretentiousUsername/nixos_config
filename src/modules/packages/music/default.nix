{ lib, config, pkgs, ... }:

{
  imports = [
    ./audacity.nix
    ./supercollider.nix
    ./milkytracker.nix
  ];

  music = {
    audacity.enable = lib.mkDefault true;
    supercollider.enable = lib.mkDefault true;
    milkytracker.enable = lib.mkDefault true;
  };
}
