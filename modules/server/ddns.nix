{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];

    options.mods.server.ddns = {
      enable = lib.mkEnableOption "ddns";
    };
    config = lib.mkIf config.mods.server.ddns.enable {
      sops.secrets."ddns/config_json" = {
        sopsFile = ../../secrets/ddns.yaml;
        mode = "0400";
        restartUnits = ["ddns-updater.service"];
      };

      services.ddns-updater = {
        enable = true;

        environment = {
          SERVER_ENABLED = "no";
          CONFIG_FILEPATH = "%d/config.json";
          PERIOD = "5m";
        };
      };

      systemd.services.ddns-updater.serviceConfig.LoadCredential = [
        ("config.json:" + config.sops.secrets."ddns/config_json".path)
      ];
    };
  };
}
