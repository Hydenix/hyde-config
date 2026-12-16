<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=hyde-config&amp;subtitle=config+parser+and+watcher&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/hyde-config"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/hyde-config/stars.svg" /></a>
  <a href="https://github.com/Hydenix/hyde-config/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/hyde-config/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/hyde-config/actions/workflows/build.yml"><img alt="CI status" src="https://github.com/Hydenix/hyde-config/actions/workflows/build.yml/badge.svg" /></a>
</p>

## Overview

Nix packaging of [HyDE-Project/hyde-config](https://github.com/HyDE-Project/hyde-config), a configuration parser and watcher for HyDE. The source is not copied here: it is downloaded at the revision pinned in `.tack/pins.lock.json`.

- 👀 Runs as the `hyde-config` user service
- ❄️ Reproducible Go build
- 🧩 NixOS and Home Manager modules

## Usage

```sh
nix build github:Hydenix/hyde-config   # try it, result appears in ./result
```

### With flakes (`flake.lock`)

No tack needed:

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hyde-config.url = "github:Hydenix/hyde-config";
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update hyde-config   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.hyde-config]
url = "github:Hydenix/hyde-config"
```

```sh
tack update hyde-config
```

### Enable it

```nix
# configuration.nix (Home Manager: use hyde-config.homeModules.default)
{ inputs, ... }:
{
  imports = [ inputs.hyde-config.nixosModules.default ];
  services.hyde-config.enable = true;
}
```

> [!NOTE]
> Don't enable it where something else already installs `hyde-config.service`.

## Outputs

| Output | Provides |
| --- | --- |
| `packages.<system>.default` | the package |
| `overlays.default` | build it with your own nixpkgs |
| `nixosModules.default`, `homeModules.default` | `services.hyde-config.enable` |

There are no flake inputs, so `follows` doesn't work on this repo. Use `overlays.default` to build with your own nixpkgs.

## Development

```sh
nix build              # build into ./result
nix develop            # dev shell (or `direnv allow`)
tack update src        # move to HyDE's newest commit, then commit the lock
```

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

## License

Upstream's own license applies to its source.

<p align="center">
  <a href="https://github.com/Hydenix/hyde-config/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/hyde-config.svg?mode=dark" /></a>
</p>
