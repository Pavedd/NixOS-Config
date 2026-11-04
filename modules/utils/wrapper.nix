
{ ... }:

let
  wrapWithArgs =
    {
      pkgs
    , package
    , name
    , executable ? package.meta.mainProgram
    , args ? []
    }:

    pkgs.runCommand "${package.pname or package.name}-${name}" {
      nativeBuildInputs = [ pkgs.makeWrapper ];
    } ''
      mkdir -p "$out/bin"

      makeWrapper \
        "${package}/bin/${executable}" \
        "$out/bin/${name}" \
        ${builtins.concatStringsSep " " (
          map (arg: "--add-flag '${arg}'") args
        )}
    '';
in
{
  flake = {
    inherit wrapWithArgs;
  };
}

