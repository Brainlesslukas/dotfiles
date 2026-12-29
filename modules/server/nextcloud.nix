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

    options.mods.server.nextcloud = {
      enable = lib.mkEnableOption "nextcloud";
    };

    config = lib.mkIf config.mods.server.nextcloud.enable {
      services.postgresql = {
        enable = true;
        ensureDatabases = ["nextcloud"];
        ensureUsers = [
          {
            name = "nextcloud";
            ensureDBOwnership = true;
          }
        ];
      };

      services.nextcloud = {
        package = pkgs.nextcloud33;
        enable = true;
        hostName = "haible.net";
        database.createLocally = true;
        home = "/mnt/nas/cloud/data";
        config = {
          dbtype = "pgsql";
          dbname = "nextcloud";
          dbuser = "nextcloud";
          dbhost = "/run/postgresql";
        };
        settings = {
          maintenance_window_start = 1;
          default_phone_region = "DE";
          log_type = "systemd";
          serverid = 0;
        };
      };

      systemd.tmpfiles.rules = [
        "d /mnt/nas/cloud 0750 nextcloud nextcloud -"
        "d /mnt/nas/cloud/data 0750 nextcloud nextcloud -"
        "d /mnt/nas/cloud/data/config 0750 nextcloud nextcloud -"
      ];

      services.nginx.virtualHosts."${config.services.nextcloud.hostName}".listen = [
        {
          addr = "127.0.0.1";
          port = 9000;
        }
      ];
    };
  };
}
