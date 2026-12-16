# `services.hyde-config`: hyde-config.service from this repo, pointing at the
# Nix package. Do not enable it where something else already installs that unit.
{ self, ... }:
let
  options =
    { lib, pkgs, ... }:
    {
      options.services.hyde-config = {
        enable = lib.mkEnableOption "the hyde-config watcher";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hyde-config.packages.\${system}.default";
          description = "The hyde-config package to run.";
        };
      };
    };

  description = "HyDE Configuration Parser Service";
  target = "graphical-session.target";

  # %h is the user's home directory, expanded by systemd.
  execStartPre = pkgs: [
    "${pkgs.coreutils}/bin/mkdir -p %h/.config/hyde"
    "${pkgs.coreutils}/bin/mkdir -p %h/.local/state/hyde"
  ];
in
{
  flake = {
    modules.nixos.hyde-config =
      { config, lib, pkgs, ... }:
      let
        cfg = config.services.hyde-config;
      in
      {
        imports = [ options ];

        config = lib.mkIf cfg.enable {
          environment.systemPackages = [ cfg.package ];
          systemd.user.services.hyde-config = {
            inherit description;
            after = [ target ];
            partOf = [ target ];
            wantedBy = [ target ];
            environment.DISPLAY = lib.mkDefault ":0";
            serviceConfig = {
              ExecStartPre = execStartPre pkgs;
              ExecStart = lib.getExe cfg.package;
              Restart = "on-failure";
              RestartSec = "5s";
            };
          };
        };
      };

    modules.homeManager.hyde-config =
      { config, lib, pkgs, ... }:
      let
        cfg = config.services.hyde-config;
      in
      {
        imports = [ options ];

        config = lib.mkIf cfg.enable {
          home.packages = [ cfg.package ];
          systemd.user.services.hyde-config = {
            Unit = {
              Description = description;
              After = [ target ];
              PartOf = [ target ];
            };
            Service = {
              Environment = [ "DISPLAY=:0" ];
              ExecStartPre = execStartPre pkgs;
              ExecStart = lib.getExe cfg.package;
              Restart = "on-failure";
              RestartSec = "5s";
            };
            Install.WantedBy = [ target ];
          };
        };
      };

    nixosModules.default = self.modules.nixos.hyde-config;
    homeModules.default = self.modules.homeManager.hyde-config;
  };
}
