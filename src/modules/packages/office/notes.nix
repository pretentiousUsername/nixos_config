{ pkgs, pkgs-zotero, config, lib, ... }:

{
  options = {
    office.notes.enable = lib.mkEnableOption "Enable note-taking stuff.";
  };

  config = lib.mkIf config.office.notes.enable {

  nixpkgs.config.permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];

    users.users.pines.packages = (with pkgs; [
      anytype
      zettlr
      # rcu
    ]) ++ (with pkgs-zotero; [
      zotero
    ]);
  };
}
