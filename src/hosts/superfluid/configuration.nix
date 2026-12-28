{ config, networking, hardware, services, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.nixos-hardware.nixosModules.framework-amd-ai-300-series
  ];

  networking.hostName = "superfluid"; # Define your hostname.

  environment.variables = {
    GDK_SCALE = "1.25";
    GDK_DPI_SCALE = "1.25";
    # GDK_DPI_SCALE = "1.00";
    QT_QUTO_SCREEN_SCALE_FACTOR = "1.25";
    _JAVA_OPTIONS = "-Dsun.java2d.uiscale=1.25";
  };

  # services.syncthing.settings = {
  #   # folders = {
  #   #   "Music".devices = [ "phone" ];
  #   # };
  # };

  fonts.fontconfig = {
    antialias = true;
    hinting = {
      enable = true;
      style = "slight";
    };
    subpixel.rgba = "rgb";
  };

  desktop.i3.enable = true;

  services.displayManager = {
    defaultSession = "none+i3";
  };

  office = {
    finance.enable = true;
    libreoffice.enable = true;
    notes.enable = true;
    printing.enable = true;
    typesetting.enable = true;
    utils.enable = true;
  };

  system-config.usb-flashing.enable = true;

  internet.chromium.enable = true;

  # development = {
  #   fonts.enable = true;
  # };

  system-services.syncthing.enable = true;
  services.syncthing.settings.folders = {

    "Music" = {
      devices = [ "molecule" "kapitsa" ];
    };

    "Pictures" = {
      devices = [ "kapitsa" ];
    };

    "Documents" = {
      devices = [ "kapitsa" ];
    };

    "Videos" = {
      devices = [ "kapitsa" ];
    };

    "Projects" = {
      devices = [ "kapitsa" ];
    };

    "Music projects" = {
      devices = [ "kapitsa" ];
    };

    "Pandoc" = {
      devices = [ "kapitsa" ];
    };

    "Fonts" = {
      devices = [ "kapitsa" ];
    };

  };


  # ALSA UCM prevents the microphone from working on Framework laptops for
  # some reason. (See <https://github.com/NixOS/nixos-hardware/issues/1603>.)
  services.pipewire.wireplumber.extraConfig.no-ucm = {
    "monitor.alsa.properties" = {
      "alsa.use-ucm" = false;
    };
  };

  services.libinput.touchpad.disableWhileTyping = true;
  services.fwupd.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
