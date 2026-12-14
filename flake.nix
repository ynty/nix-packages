{
  description = "Nix software packages that I used in my systems.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    omp = {
      url = "github:can1357/oh-my-pi";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    pi = {
      url = "github:earendil-works/pi";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    inputs:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = inputs.nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        import ./packages {
          inherit inputs system;
        }
      );
    };
}
