{ self, ... }:{
  flake.homeModules.nvim = { pkgs, config, ... }: 
    
    let
      my-nvim = self.wrapWithArgs {
        pkgs = pkgs;
        package = pkgs.neovim;
        name = "nvim";
        args = [
          "-u"
          "/etc/nixos/nonNix/nvim/init.lua"
        ];
      };
    in
    {
      home.packages = [
        my-nvim

#extra pkgs
          pkgs.luajitPackages.luarocks_bootstrap
            pkgs.xclip
            pkgs.wl-clipboard

#the most important language servers
            pkgs.lua-language-server
            pkgs.nixd
            pkgs.clang-tools
            pkgs.pyright
            pkgs.markdown-oxide

      ];
      home.sessionVariables = {
        EDITOR = "nvim";
      };


    };


  }
