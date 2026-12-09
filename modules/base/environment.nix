{
  flake.nixosModules.environment = {pkgs, ... }: {
    environment.sessionVariables = {
      PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
      NH_FLAKE = "/etc/nixos";
      TERM = "xterm-256color";    
      EDITOR = "nvim";
      PKGS_FILE = "/etc/nixos/modules/pkgs.nix";
      PKGS_HOME_FILE = "/etc/nixos/modules/home/pkgs.nix";
      THEME_FILE = "/etc/nixos/modules/variables/_theme.nix";
    };

    environment.shellAliases = {
      nvim = "nvim -u /etc/nixos/nonNix/nvim/init.lua";
    };


  };
}
