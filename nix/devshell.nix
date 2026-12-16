{
  perSystem =
    { pkgs, self', ... }:
    {
      devShells.default = pkgs.mkShell {
        # The compiler and libraries come from the package.
        inputsFrom = [ self'.packages.default ];
        packages = [
          pkgs.nixfmt
          pkgs.tack
        ];
      };
    };
}
