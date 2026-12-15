{inputs, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    imports = [inputs.sops-nix.nixosModules.sops];

    options.mods.security.sops = {
      enable = lib.mkEnableOption "sops profile";
    };

    config = lib.mkIf config.mods.security.sops.enable {
      sops.age.keyFile = "/var/lib/sops-nix/key.txt";
    };
  };
}
