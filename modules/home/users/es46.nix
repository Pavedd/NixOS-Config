{
  inputs,
  self,
  withSystem,
  ...
}: {
  flake.homeConfigurations.es46 = withSystem "x86_64-linux" (
    { pkgs, ... }:
    inputs.home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [
        self.homeModules.es46
        inputs.stylix.homeModules.stylix
      ];
    }
  );

  flake.homeModules.es46 = {
    pkgs,
    config,
    ...
  }: {
    imports = [
      self.homeModules.environment
      self.homeModules.desktopEnv

      self.homeModules.pkgs
      self.homeModules.git
      self.homeModules.fish

      self.homeModules.tmux
      self.homeModules.nvim
      self.homeModules.lazygit
      self.homeModules.starship

      self.homeModules.mpd
      self.homeModules.opencode
    ];


    home = {
      username = "es46";
      homeDirectory = "/home/es46";
    };

    programs.home-manager.enable = true;

    # Nicely reload system units when changing configs
    systemd.user.startServices = "sd-switch";

    # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
    home.stateVersion = "24.11";
  };
}
