{
    self,
    ...
}: { flake.nixosModules.sharedInputs = { config, pkgs, ... }: 

{

  imports = [
      self.nixosModules.bootLoader
      self.nixosModules.desktopEnv
      self.nixosModules.timeZone
      self.nixosModules.networking
      self.nixosModules.baseServices
      self.nixosModules.environment
      self.nixosModules.keyboard

      self.nixosModules.devenvs
      self.nixosModules.stylix
      self.nixosModules.pkgs
      self.nixosModules.nix-ld
      self.nixosModules.opentablet       
      self.nixosModules.appimage

      self.nixosModules.es46
  ];

 
 nix = {
    settings = {
      experimental-features = "nix-command flakes";
      nix-path = config.nix.nixPath;
      trusted-users = [ "root" "@wheel" ];
    };

    channel.enable = false;
  };
};
} 
