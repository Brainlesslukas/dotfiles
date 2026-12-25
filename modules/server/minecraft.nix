{
  flake.modules.nixos.default = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.mods.server.minecraft = {
      enable = lib.mkEnableOption "minecraft";
    };

    config = lib.mkIf config.mods.server.minecraft.enable {
      services.minecraft-server = {
        package = pkgs.papermc;
        enable = true;
        eula = true;
        openFirewall = true;
        declarative = true;
        jvmOpts = "-Xms1024M -Xmx1024M";
      };
    };
  };
}
