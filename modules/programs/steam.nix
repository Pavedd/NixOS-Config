{
  flake.nixosModules.steam = {pkgs, config,   ...}: {
    hardware.steam-hardware.enable = true;
    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
    };
    programs.gamemode.enable = true;

 environment.systemPackages = with pkgs; [
   unstable.amethyst-mod-manager
 ];
#
# enviroment.sessionVariables = {
#
#
# };

  };
}
