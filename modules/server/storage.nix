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
      boot.supportedFilesystems = ["nfs"];

      fileSystems."/mnt/nas" = {
        device = "192.168.178.64:/server";
        fsType = "nfs";
        options = [
          "nfsvers=3"
          "noatime"
          "nofail"
          "x-systemd.automount"
          "x-systemd.idle-timeout=0"
          "retrans=5"
          "retry=5"
        ];
      };
    };
  };
}
