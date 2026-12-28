{ pkgs, config, lib, ... }:

{
  imports = [
    ./steam.nix
    ./hero-launcher.nix
    ./gamemode.nix
  ];

  gaming = {
    gamemode.enable = lib.mkDefault false;
    steam.enable = lib.mkDefault false;
    heroic-launcher.enable = lib.mkDefault false;
  };
}
