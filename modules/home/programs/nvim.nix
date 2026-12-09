{ self, ... }:{
  flake.homeModules.nvim = { pkgs, config, ... }: 
   {
      home.packages = [
        pkgs.neovim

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
      home.shellAliases = {
        nvim = "nvim -u /etc/nixos/nonNix/nvim/init.lua";
      };


    };


  }
