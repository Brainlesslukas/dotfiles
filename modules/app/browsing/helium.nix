{inputs, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    imports = [inputs.helium-flake.nixosModules.default];

    options.mods.apps.browsing.helium = {
      enable = lib.mkEnableOption "Enable Helium Browser";
    };

    config = lib.mkIf config.mods.apps.browsing.helium.enable {
      programs.helium.enable = true;
    };
  };
}
