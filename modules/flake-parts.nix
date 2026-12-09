{ inputs, self, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules 
    inputs.home-manager.flakeModules.home-manager
  ];
  systems = [
    "x86_64-linux"
    "aarch64-linux"
  ];
  perSystem = { system, ... }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      overlays = [
        self.overlays.unstable
        inputs.fenix.overlays.default
      ];
      config.allowUnfree = true;
    };
  };

}
