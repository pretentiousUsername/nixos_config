{ pkgs, config, inputs, lib, ... }:

{
  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  options = {
    system-services.syncthing.enable = lib.mkEnableOption "Enable the SyncThing service.";
    
  };

  config = lib.mkIf config.system-services.syncthing.enable {
    # Enable/configure Synthing
    services.syncthing = {
      enable = true;
      user = "pines";
      openDefaultPorts = true;
      guiPasswordFile = config.sops.secrets."syncthing/password".path;
      dataDir = "/home/pines/";
      settings = {
        folders = {

          "Music" = {
            path = "/home/pines/Music";
          };

          "Pictures" = {
            path = "/home/pines/Pictures";
          };

          "Documents" = {
            path = "/home/pines/Documents";
          };

          "Videos" = {
            path = "/home/pines/Videos";
          };

          "Projects" = {
            path = "/home/pines/Projects";
            ignorePerms = false;
          };

          "Music projects" = {
            path = "/home/pines/'Music projects'";
            ignorePerms = false;
          };

          "Pandoc" = {
            path = "/home/pines/.pandoc";
            ignorePerms = false;
          };

          "Fonts" = {
            path = "/home/pines/.local/share/fonts";
            ignorePerms = false;
          };

        };
        options = {
          urAccepted = -1;
        };
        devices = {
          "molecule" = { id = "QXT5WWC-XV7VLUM-M643TF6-DUNJZDW-JECKVXZ-ROW76TP-ZJB5HWA-T3U32Q2"; };
          "superfluid" = { id = "T4HGIGS-TUVTXBS-TUXLT5T-WBXJWBC-FRMZOYM-5UXQB2E-4FPH6MR-UVFA5QD"; };
          "kapitsa" = { id = "2DDOCQL-PZTGQIG-OZZZGNT-UKPODLQ-VJEWHGW-B2PYNGN-VRY3MRD-YKTDRQP"; };
        };
        gui.user = "pines";
      };
    };
  };
}
