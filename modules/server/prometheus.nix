{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];
    options.mods.server.prometheus = {
      enable = lib.mkEnableOption "prometheus";
    };

    config = lib.mkIf config.mods.server.prometheus.enable {
      services.prometheus = {
        enable = true;
        port = 9090;

        exporters = {
          node = {
            enable = true;
            enabledCollectors = [
              "ethtool"
              "softirqs"
              "systemd"
              "tcpstat"
              "wifi"
            ];
            port = 9100;
          };
        };

        scrapeConfigs = [
          {
            job_name = "node_exporter";
            static_configs = [
              {
                targets = ["127.0.0.1:${toString config.services.prometheus.exporters.node.port}"];
              }
            ];
          }
        ];
      };
    };
  };
}
