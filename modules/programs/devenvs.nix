{
  flake.nixosModules.devenvs = { ... }: {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;  # Enables better Nix integration
    };
   };
}
