{
  flake.homeModules.tmux = {lib, pkgs, ... }:  {
    home.packages = with pkgs; [
      tmux
    ];
      home.shellAliases = {
        tmux = "tmux -f /etc/nixos/nonNix/tmux/tmux.conf";
      };

  };
}
