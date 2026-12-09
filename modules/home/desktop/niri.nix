{
  flake.nixosModules.niri = { pkgs, ... }: {
      programs.niri = {
        enable = true;
        package = pkgs.unstable.niri;
      }; 
};
}
