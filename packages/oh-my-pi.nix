{ inputs, system }:
let
  ompPkgs = inputs.omp.packages.${system};
in
ompPkgs.omp
