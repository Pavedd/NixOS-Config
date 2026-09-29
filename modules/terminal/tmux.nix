{
  flake.nixosModules.tmux = {self, lib, pkgs, ... }:  

    let
      my-tmux = self.wrapWithArgs {
        package = pkgs.tmux;
        args = [
          "-f"
          "/etc/nixos/nonNix/tmux"
        ];
      };
    in
    {
      environment.systemPackages = [
        my-tmux
      ];
    };

  
}
