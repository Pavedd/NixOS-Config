{ pkgs, ... }:

let
  wrapWithArgs =
    { package
    , executable ? package.meta.mainProgram
    , args ? []
    }:

    pkgs.symlinkJoin {
      name = "${package.pname or package.name}-wrapped";

      paths = [ package ];

      nativeBuildInputs = [ pkgs.makeWrapper ];

      postBuild = ''
        wrapProgram "$out/bin/${executable}" \
          ${builtins.concatStringsSep " " (
            map (arg: "--add-flag '${arg}'") args
          )}
      '';
    };
in
{
  flake = {
    inherit wrapWithArgs;
  };
}
