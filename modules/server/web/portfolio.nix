{
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    options.mods.server.web.portfolio = {
      enable = lib.mkEnableOption "portfolio";
    };

    config =
      lib.mkIf config.mods.server.web.portfolio.enable {
      };
  };
}
