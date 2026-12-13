{
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    options.mods.services.ssh = {
      enable = lib.mkEnableOption "Enable SSH connection";
    };

    config = lib.mkIf config.mods.services.ssh.enable {
      services.openssh = {
        enable = true;
        openFirewall = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "no";
          AllowUsers = [userName];
          MaxAuthTries = 5;
          PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
        };
      };
    };
  };
}
