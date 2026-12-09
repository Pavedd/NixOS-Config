
{
  flake.homeModules.pkgs = { pkgs, ... }: {
    home.packages = with pkgs; [

      # Version Control
      git

      # Dev tools
      nodejs_24
      yarn-berry
      typescript
      arduino
      arduino-ide
      arduino-cli

      # 3D design
      #bambu-studio
      unstable.orca-slicer

      # Web
      firefox
      librewolf
      ungoogled-chromium
      pywalfox-native
      unstable.yt-dlp

      # Email & File sharing
      thunderbird
      localsend
      croc

      # Terminal & Shell
      starship
      bacon

      # Text Editing
      gnome-text-editor
      libreoffice

      # File Browsing & Utilities
      nautilus
      gparted
      gnome-disk-utility
      kdePackages.filelight

      # Multimedia & Graphics
      eog
      blender
      krita
      aseprite
      obs-studio
      mpd

      # Games
      prismlauncher

      # Networking Tools
      networkmanagerapplet
      blueman
      bluetui
      impala

      # Authentication & Policy
      polkit
      polkit_gnome

   ];
  };
}

