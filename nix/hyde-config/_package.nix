{ lib, buildGoModule, src }:
buildGoModule {
  pname = "hyde-config";
  version = "0.1.0";

  inherit src;

  vendorHash = "sha256-qQ7rr2Y+AnnuyW/N/ogwzT6lvyixHK31lM77Sv3ziiE=";
  proxyVendor = true;

  meta = {
    description = "Configuration parser and watcher for HyDE";
    homepage = "https://github.com/HyDE-Project/hyde-config";
    # As declared in PKGBUILD.template and .goreleaser.yaml.
    license = lib.licenses.mit;
    mainProgram = "hyde-config";
    platforms = lib.platforms.linux;
  };
}
