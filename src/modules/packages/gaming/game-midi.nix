{ pkgs, config, lib, ... }:

{
  options = {
    gaming.midi.enable = lib.mkEnableOption "Enable FluidSynth.";
  };

  config = lib.mkIf config.gaming.midi.enable {
  users.users.pines.packages = with pkgs; [ fluidsynth ];
  };
}
