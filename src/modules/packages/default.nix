{ config, lib, pkgs, ... }:

{
  imports = [
    ./system
    ./desktop
    ./development
    ./gaming
    ./graphics
    ./internet
    ./media
    ./music
    ./office
    ./hardware
  ];

}
