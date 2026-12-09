{
  flake.nixosModules.desktopEnv = {pkgs, ... }: {

    fonts.fontDir.enable = true;

    services.upower.enable = true;

    services.auto-cpufreq.enable = true;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono 
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];

      programs.niri = {
        enable = true;
        package = pkgs.unstable.niri;
      }; 
 

  stylix.targets = {
    font-packages.enable = true;
    fontconfig.enable = true;
    gnome.enable = true; 
    gtk.enable = true;
    qt.enable = true;
  };

  qt.enable = true;

  };
}
