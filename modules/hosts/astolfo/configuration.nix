
{
  inputs,
  self,
  withSystem,
  ...
}: {
  flake.nixosConfigurations.astolfo = withSystem "x86_64-linux" (
    { pkgs, ... }:
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        { nixpkgs.pkgs = pkgs; }

        self.nixosModules.llama-cpp
        self.nixosModules.astolfo-hardware
        self.nixosModules.defaultConf
        self.nixosModules.astolfo
        self.nixosModules.amd
        self.nixosModules.rocm
        # self.nixosModules.ollama
        self.nixosModules.docker
        self.nixosModules.vr
        self.nixosModules.flatpack
        inputs.stylix.nixosModules.stylix
        inputs.milk-grub-theme.nixosModule
        inputs.nix-flatpak.nixosModules.nix-flatpak
      ];
    }
  );

  flake.nixosModules.astolfo = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      self.nixosModules.steam
      # self.nixosModules.vr
    ];

    networking.hostName = "astolfo";

    # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
    system.stateVersion = "24.11";
  };
}

