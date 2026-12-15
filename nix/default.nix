{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hyde-config;
      hyde-config = self.modules.homeManager.hyde-config;
    };

    # Use it as `package = pkgs.hyde-config` once the overlay is applied.
    overlays.default = final: _prev: {
      hyde-config = final.callPackage ./hyde-config/_package.nix { src = inputs.src-hyde-config; };
    };
  };
}