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
    options.mods.server.storage = {
      enable = lib.mkEnableOption "storage";
    };

    config = lib.mkIf config.mods.server.storage.enable {
      sops.secrets."storage/username" = {
        sopsFile = ../../secrets/storage.yaml;
      };
      sops.secrets."storage/password" = {
        sopsFile = ../../secrets/storage.yaml;
      };
      sops.templates."storage" = {
        content = ''
          username=${config.sops.placeholder."storage/username"}
          password=${config.sops.placeholder."storage/password"}
        '';
      };

      environment.systemPackages = [pkgs.cifs-utils];
      fileSystems."/mnt/storage" = {
        device = "//192.168.178.64/server";
        fsType = "cifs";
        options = let
          automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s";
        in [
          "${automount_opts},credentials=${config.sops.templates."storage".path},uid=1000,gid=immich,file_mode=0664,dir_mode=0775"
        ];
      };
    };
  };
}
