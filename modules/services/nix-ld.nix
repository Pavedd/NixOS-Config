{
  flake.nixosModules.nix-ld = { options, pkgs, ... }: {
    programs.nix-ld = {
      enable = true;
  
      libraries = options.programs.nix-ld.libraries.default ++ (
        with pkgs; [
          # Core runtime
          stdenv.cc.cc.lib
          glib
          openssl
          icu
          libelf
          cacert
  
          # Graphics
          cairo
          fontconfig
          freetype
          libdrm
          libGL
          libGLU
          libva
  
          # GTK / desktop
          gtk2
          gtk3
          dconf
          dbus
          dbus-glib
  
          # X11
          libice
          libsm
          libx11
          libxcb
          libxcomposite
          libxcursor
          libxdamage
          libxext
          libxfixes
          libxft
          libxi
          libxinerama
          libxrandr
          libxrender
          libxscrnsaver
          libxshmfence
          libxt
          libxtst
          libxxf86vm
  
          # XCB utilities
          libxcb-util
          libxcb-errors
          libxcb-image
          libxcb-keysyms
          libxcb-render-util
          libxcb-wm
  
          # Wayland
          wayland
          libxkbcommon
  
          # Audio
          libpulseaudio
          pipewire
  
          # Media
          flac
          libogg
          libvorbis
          libjpeg
          libpng
          libtiff
  
          # Other common dependencies
          krb5
        ]
      );
    };
  };
}
