{

 flake.nixosModules.llama-cpp = { pkgs, config, ... }:{
    
  environment.systemPackages = with pkgs; [
#    unstable.llama-cpp
    unstable.llama-cpp-rocm
  ];
 };
}
