{self, ... }: {
  flake.nixosModules.niri = { pkgs, ... }: let
      my-niri = self.wrapWithArgs {
        pkgs = pkgs;
        package = pkgs.unstable.niri;
        name = "niric";
        args = [
          "--config"
          "/etc/nixos/nonNix/niri/config.kdl"
        ];
      };
    in {
      
      programs.niri = {
        enable = true;
        package = pkgs.unstable.niri;
      }; 

      environment.systemPackages = [
      my-niri
      ];





      };



}
