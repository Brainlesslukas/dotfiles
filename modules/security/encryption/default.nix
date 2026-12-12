_: {
  flake.nixosModules.modulesSecurityEncryption = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.mods.security.encryption = {
      enable = lib.mkEnableOption "encryption profile";
    };

    config = lib.mkIf config.mods.security.encryption.enable {
      environment.systemPackages = [
        pkgs.bitwarden-desktop
        pkgs.bitwarden-cli
      ];
    };
  };
}
