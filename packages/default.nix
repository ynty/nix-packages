{ inputs, system }:
{
  oh-my-pi = import ./oh-my-pi.nix { inherit inputs system; };
  pi-harness = import ./pi-harness.nix { inherit inputs system; };
}
