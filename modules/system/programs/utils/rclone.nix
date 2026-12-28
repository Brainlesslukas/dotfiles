{inputs, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    config,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    imports = [
      inputs.home-manager.nixosModules.home-manager
      inputs.sops-nix.nixosModules.sops
    ];
    environment.systemPackages = with pkgs; [rclone];

    sops.secrets."rclone.conf" = {
      sopsFile = ../../../../secrets/rclone.yaml;
      owner = userName;
    };

    home-manager.users.${userName} = {
      systemd.user.services.mount-cloud = let
        mountDir = "/home/${userName}/Cloud";
        configPath = config.sops.secrets."rclone.conf".path;
      in {
        Unit = {
          Description = "Mount Cloud to the filesystem";
          After = ["network-online.target"];
          Wants = ["network-online.target"];
        };
        Service = {
          Type = "notify";
          ExecStartPre = [
            "-/run/wrappers/bin/fusermount3 -u ${mountDir}"
            "${pkgs.coreutils}/bin/mkdir -p ${mountDir}"
          ];
          ExecStart = ''
            ${pkgs.rclone}/bin/rclone mount Cloud: ${mountDir} \
              --config=${configPath} \
              --vfs-cache-mode full \
              --vfs-cache-max-age 1m \
              --dir-cache-time 30s \
              --poll-interval 15s
          '';
          ExecStop = "/run/wrappers/bin/fusermount3 -u ${mountDir}";
          Restart = "on-failure";
          RestartSec = 5;
        };
        Install.WantedBy = ["default.target"];
      };
    };
  };
}
