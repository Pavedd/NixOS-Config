{
 flake.homeModules.vscode = { pkgs, config, ... }:{
  programs.vscode = {
  enable = true;
  package = pkgs.vscode.fhsWithPackages (ps: with ps; [
      pkg-config       
    ]);

  };
 };
}
