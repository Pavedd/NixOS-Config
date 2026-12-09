{
  flake.nixosModules.baseServices = { pkgs, config, ... }:
  {
    services.udisks2.enable = true;


    services.pulseaudio = {
      enable = false;
      support32Bit = true;
    };
    hardware.bluetooth = { enable = true; };


# Enable audio through pipewire
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };



    services.printing = {
      enable = true;
      drivers = with pkgs; [
        cups-filters
          cups-browsed
      ];
    };
  };
}
