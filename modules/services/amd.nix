{
  flake.nixosModules.amd = 
  {
    config,
    lib,
    pkgs,
    ...
  }:
  {
    hardware.amdgpu.overdrive.enable = true;

    environment.variables = {
      RUSTICL_ENABLE = "radeonsi";
    };
    hardware.graphics = {
      enable = true;
      package = pkgs.unstable.mesa;
      extraPackages = with pkgs; [
        mesa.opencl # Enables Rusticl (OpenCL) support
      ];
    };
    environment.systemPackages = with pkgs; [
      lact
    ];
    services.lact.enable = true;
  };
}
