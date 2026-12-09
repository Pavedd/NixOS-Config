{self, ... }: {
  flake.homeModules.desktopEnv = {pkgs, ...}: {
    imports = [
      self.homeModules.kitty
      self.homeModules.noctalia
      self.homeModules.niri
      self.homeModules.stylix
      self.homeModules.obsidian
      self.homeModules.vscode
    ];

    stylix.targets = {
      font-packages.enable = true;
      fontconfig.enable = true;
      gtk.enable = true;
      qt.enable = true;
    };

    fonts.fontconfig.enable = true;

    home.packages = with pkgs; [
      dejavu_fonts
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-lgc-plus
      texlivePackages.hebrew-fonts
      noto-fonts-color-emoji
      font-awesome
      powerline-fonts
      powerline-symbols
      nerd-fonts.symbols-only   
     ];

    xdg.enable = true;
    gtk = {
      enable = true;
    };
    qt = {
      enable = true;
    };
 

  };
}
