{ config, lib, pkgs, ... }:

{
  imports = [
    ./nvidia.nix
  ];

  system-hardware = {
    nvidia = {
      enable = lib.mkDefault false;
      proprietary = lib.mkDefault false;
      branch = lib.mkDefault "stable";
      power-management = lib.mkDefault true;
    };
  };
}
