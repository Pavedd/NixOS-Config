{ self, ... }: {
  flake.nixosModules.tmux = {lib, pkgs, ... }:  

    let
      my-tmux = self.wrapWithArgs {
        pkgs = pkgs;
        package = pkgs.tmux;
        name = "tmux";
        args = [
          "-f"
          "/etc/nixos/nonNix/tmux/tmux.conf"
        ];
      };
    in
    {
      environment.systemPackages = [
        my-tmux
      ];
    };

  
}
