{
  flake.homeModules.git = { pkgs, config, ... }: { 
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "Pavedd";
          email = "94146946+Pavedd@users.noreply.github.com";
        };
        init.defaultBranch = "main";
        safe.directory = "/etc/nixos";
      };
    };
  };
}
