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

    sops.secrets."nfs/username" = {
      sopsFile = ../../secrets/nfs.yaml;
    };
    sops.secrets."nfs/password" = {
      sopsFile = ../../secrets/nfs.yaml;
    };
    sops.templates."nfs" = {
      content = ''
        username=${config.sops.placeholder."nfs/username"}
        password=${config.sops.placeholder."nfs/password"}
      '';
    };

    environment.systemPackages = [pkgs.cifs-utils];
    fileSystems."/mnt/storage" = {
      device = "//192.168.178.64/server";
      fsType = "cifs";
      options = let
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s";
      in [
        "${automount_opts},credentials=${config.sops.templates."nfs".path},uid=1000,gid=immich,file_mode=0664,dir_mode=0775"
      ];
    };
  };
}
