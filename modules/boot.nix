{
 flake.nixosModules.bootLoader = { config, pkgs, ... }: {
    boot.loader.systemd-boot.enable = false;
    boot.loader.grub = {
      enable = true;
      milk-theme.enable = true;   
      device = "nodev";
      useOSProber = true;
      efiSupport = true;
    };
    boot.loader.efi.canTouchEfiVariables = true;
   };
}

