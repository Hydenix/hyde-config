{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hyde-config = build pkgs;
        default = self'.packages.hyde-config;
      };
      checks.hyde-config = self'.packages.hyde-config;
    };

  # For consumers that want hyde-config built with their own nixpkgs.
  flake.overlays.default = final: _prev: { hyde-config = build final; };
}
