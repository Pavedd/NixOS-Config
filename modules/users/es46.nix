{
  flake.nixosModules.es46 = {
    config,
    pkgs,
    ...
  }: {
    programs.fish.enable = true;
    users.users = {
      es46 = {
        isNormalUser = true;
        description = "es46";

        extraGroups = [ "wheel" "networkmanager" "dialout" "seat" "adbusers" "docker" ];
        packages = with pkgs; [];
        shell = pkgs.fish;
      };
    };
  };
}

