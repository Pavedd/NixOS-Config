{
  flake.homeModules.niri = { pkgs, ... }: {
    home.packages = [pkgs.niri];
     home.shellAliases = {
        niric = "exec niri-session --config /etc/nixos/nonNix/niri/config.kdl";
      };
};
}
