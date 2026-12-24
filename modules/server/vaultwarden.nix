{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    pkgs,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    imports = [
      inputs.home-manager.nixosModules.home-manager
      inputs.sops-nix.nixosModules.sops
    ];

    options.mods.server.vaultwarden = {
      enable = lib.mkEnableOption "vaultwarden";
    };

    config = lib.mkIf config.mods.server.vaultwarden.enable {
      sops.secrets."vaultwarden/admin_token" = {
        sopsFile = ../../secrets/vaultwarden.yaml;
      };

      sops.templates."vaultwarden.env" = {
        content = ''
          ADMIN_TOKEN=${config.sops.placeholder."vaultwarden/admin_token"}
        '';
        owner = userName;
      };

      services.vaultwarden = {
        package = pkgs.vaultwarden-postgresql;
        dbBackend = "postgresql";
        configurePostgres = true;
        domain = "192.168.178.196";
        environmentFile = config.sops.secrets."vaultwarden.env".path;
        config = {
          SIGNUPS_ALLOWED = false;
          ROCKET_ADDRESS = "0.0.0.0";
          ROCKET_PORT = 8000;
          ROCKET_LOG = "normal";
        };
      };
      networking.firewall.allowedTCPPorts = [8000];
    };
  };
}
