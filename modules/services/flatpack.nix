{...}:{
  flake.nixosModules.flatpack = { pkgs, config, ... }: {
services.flatpak.enable = true;
services.flatpak.packages = [
  { appId = "net.retrodeck.retrodeck"; origin = "flathub";  }
];
};
}
