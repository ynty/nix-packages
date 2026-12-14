{
  description = "Nix software packages that I used in my systems.";

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    omp = {
      url = "github:can1357/oh-my-pi/v19.6.1";
      inputs = {
        # nixpkgs.follows = "nixpkgs";
      };
    };

    pi = {
      url = "github:earendil-works/pi/stable";
    };
  };

  outputs =
    inputs@{ nixpkgs, omp, pi, ... }:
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
        pi-harness = import ./packages/pi-harness.nix { inherit inputs system; };
      });
    };
}
