{ inputs, ... }: {
  flake.homeModules.noctalia = { pkgs, config, ... }: {
    home.packages = [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    home.sessionVariables = {
      NOCTALIA_CONFIG_HOME = "/etc/nixos/nonNix";
    };

    systemd.user.sessionVariables = {
      NOCTALIA_CONFIG_HOME = "/etc/nixos/nonNix";
    };
  };
}

