{
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    options.mods.server.grafana = {
      enable = lib.mkEnableOption "Grafana";
    };

    config = lib.mkIf config.mods.server.grafana.enable {
      sops.secrets."grafana/secret_key" = {
        sopsFile = ../../secrets/grafana.yaml;
      };

      services.grafana = {
        enable = true;
        settings = {
          security.secret_key = config.sops.placeholder."grafana/secret_key";
          server = {
            http_addr = "127.0.0.1";
            http_port = 6000;
            enforce_domain = false;
            enable_gzip = true;
            domain = "grafana.brainlesslukas.com";
          };
        };
      };
    };
  };
}
