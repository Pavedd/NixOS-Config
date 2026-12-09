{
  flake.homeModules.environment = { ... }:{
    home.shellAliases = {
      cd = "z";
      ls = "eza";
    };

    home.sessionVariables = {
      WLR_DRM_DEVICES = "/dev/dri/card1";
      MOZ_ENABLE_WAYLAND = 1;
      DIRENV_WARN_TIMEOUT = "500s";
    };

  };

}
