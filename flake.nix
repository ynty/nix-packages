{
  description = "Nix software packages that I used in my systems.";

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    omp = {
      url = "github:can1357/oh-my-pi/v19.5.1";
      inputs = {
        # nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    inputs@{ nixpkgs, omp, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system: {
        oh-my-pi = import ./packages/oh-my-pi.nix { inherit inputs system; };
      });
    };
}
