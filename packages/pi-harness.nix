{ inputs, system }:
let
  piPkgs = inputs.pi.packages.${system};
in
piPkgs.pi
