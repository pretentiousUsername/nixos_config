{ pkgs, pkgs-old, config, lib, ... }:

{
  options = {
    office.typesetting.enable = lib.mkEnableOption "Enable typesetting packages.";
  };

  config = lib.mkIf config.office.typesetting.enable {
    users.users.pines.packages = (with pkgs; [
      pandoc
      texliveFull
      typst
    ]) ++ (with pkgs-old; [
      haskellPackages.pandoc-crossref
    ]);
  };
}
