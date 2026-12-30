{ config, networking, hardware, services, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "kapitsa"; # Define your hostname.

  fonts.fontconfig = {
    antialias = true;
    hinting = {
      enable = true;
      style = "slight";
    };
    subpixel.rgba = "rgb";
  };

  desktop = {
    plasma.enable = true;
    plm.enable = true;
  };

  services.displayManager = {
    enable = true;
    defaultSession = "plasma";
  };

  system-hardware = {
    nvidia = {
      enable = true;
    };
  };

  office = {
    finance.enable = true;
    libreoffice.enable = true;
    notes.enable = true;
    printing.enable = false;
    typesetting.enable = true;
    utils.enable = true;
  };

  gaming = {
    # I play a fair amount of old games, like System Shock and DOOM, so I need
    # fluidsynth if I want to hear their soundtracks.
    midi.enable = true;
    gamemode.enable = true;
    steam.enable = true;
    heroic-launcher.enable = true;
  };

  internet.chromium.enable = false;

  # development = {
  #   fonts.enable = true;
  # };

  system-services.syncthing.enable = true;
  services.syncthing.settings.folders = {
    
    "Music" = {
      devices = [ "molecule" "superfluid" ];
    };

    "Pictures" = {
      devices = [ "superfluid" ];
    };

    "Documents" = {
      devices = [ "superfluid" ];
    };

    "Videos" = {
      devices = [ "superfluid" ];
    };

    # I'm turning this off for now, since basically everything in Projects is
    # synced with git, or something that's just not essential.
    # "Projects" = {
    #   devices = [ "superfluid" ];
    # };

    "Music projects" = {
      devices = [ "superfluid" ];
    };

    "Pandoc" = {
      devices = [ "superfluid" ];
    };

    "Fonts" = {
      devices = [ "superfluid" ];
    };

  };


  # ALSA UCM prevents the microphone from working on Framework laptops for
  # some reason. (See <https://github.com/NixOS/nixos-hardware/issues/1603>.)
  services.pipewire.wireplumber.extraConfig.no-ucm = {
    "monitor.alsa.properties" = {
      "alsa.use-ucm" = false;
    };
  };

  # If you want to use these, you'll need to give yourself permission with
  # sudo chown <user>:<group> <mount_point>
  fileSystems."/mnt/4TbInternal" = {
    device = "/dev/disk/by-uuid/96191aeb-40d5-46c8-b4dc-75d263c749a9";
    fsType = "ext4";
    options = [
      "nofail"
      "users"
      "x-gvfs-show"
      "noatime"
      "rw"
      "suid"
      "async"
      "dev"
      "exec"
    ];
  };

  fileSystems."/mnt/1TbInternal" = {
    device = "/dev/disk/by-uuid/e6c25061-70de-4bbf-9b29-63ad17585e07";
    fsType = "ext4";
    options = [
      "nofail"
      "users"
      "x-gvfs-show"
      "noatime"
      "rw"
      "suid"
      "async"
      "dev"
      "exec"
    ];
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11"; # Did you read the comment?
}
