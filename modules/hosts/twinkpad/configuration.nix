 
{
  inputs,
  self,
  withSystem,
  ...
}: {
  


  flake.nixosConfigurations.twinkpad = withSystem "x86_64-linux" (
    { pkgs, ... }:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        { nixpkgs.pkgs = pkgs; }
        self.nixosModules.twinkpad-hardware
        self.nixosModules.sharedInputs
        self.nixosModules.twinkpad
        self.nixosModules.amd
        inputs.stylix.nixosModules.stylix
        inputs.milk-grub-theme.nixosModule
      ];
    }
  );



 flake.nixosModules.twinkpad = {
  config,
  pkgs,
  ...
}: {

 imports = [
   self.nixosModules.drives
];

networking.hostName = "twinkpad";

# https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "24.11";
};
}
