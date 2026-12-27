{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
      inputs.authentik-nix.nixosModules.default
    ];

    options.mods.server.authentik = {
      enable = lib.mkEnableOption "authentik";
    };

    config = lib.mkIf config.mods.server.authentik.enable {
      sops.secrets."authentik/secret_key" = {
        sopsFile = ../../secrets/authentik.yaml;
      };
      sops.templates."authentik" = {
        content = ''
          AUTHENTIK_SECRET_KEY=${config.sops.placeholder."authentik/secret_key"}
        '';
      };

      services.authentik = {
        enable = true;
        environmentFile = config.sops.templates."authentik".path;
        settings = {
          listen = {
            http = ["0.0.0.0:7000"];
            https = ["0.0.0.0:7443"];
          };
          disable_startup_analytics = true;
          avatars = "initials";
        };
      };
      networking.firewall.allowedTCPPorts = [7000 7443];
    };
  };
}
