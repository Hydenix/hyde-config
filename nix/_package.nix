{ lib, buildGoModule }:
buildGoModule {
  pname = "hyde-config";
  version = "0.1.0";

  # Only what the build reads, so editing docs or Nix files does not rebuild it.
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../main.go
      ../go.mod
      ../go.sum
    ];
  };

  vendorHash = "sha256-qQ7rr2Y+AnnuyW/N/ogwzT6lvyixHK31lM77Sv3ziiE=";
  proxyVendor = true;

  meta = {
    description = "Configuration parser and watcher for HyDE";
    homepage = "https://github.com/ClementBobin/hyde-config";
    # As declared in PKGBUILD.template and .goreleaser.yaml.
    license = lib.licenses.mit;
    mainProgram = "hyde-config";
    platforms = lib.platforms.linux;
  };
}
