{ lib, ... }:

let
  hasModule = name: type: type == "directory" && builtins.pathExists (./. + "/${name}/default.nix");
in
{
  imports = map (name: ./. + "/${name}") (
    lib.attrNames (lib.filterAttrs hasModule (builtins.readDir ./.))
  );
}
