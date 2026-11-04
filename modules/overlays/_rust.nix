{inputs, ... }: {
  flake.overlays.unstable = final: prev: {
    fenix = import inputs.nixpkgs-unstable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
