{
  self,
  inputs,
  ...
}: {
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: let
    enabledMonitors = lib.filter (m: m.enabled) config.mods.desktop.monitors;
    resolution =
      if enabledMonitors == []
      then "1920x1080"
      else let m = lib.head enabledMonitors; in "${toString m.width}x${toString m.height}";
    kmsconFontSize =
      if enabledMonitors == []
      then 16
      else lib.max 12 (builtins.floor ((lib.head enabledMonitors).height / 60));
  in {
    imports = [inputs.bootvine.nixosModules.default];

    boot = {
      tmp.cleanOnBoot = true;
      loader = {
        limine = {
          enable = true;
          secureBoot.enable = true;
          resolution = resolution;
          biosDevice = "nodev";
          maxGenerations = 5;
          style = {
            interface.resolution = resolution;
            wallpaperStyle = "centered";
          };
        };
        efi.canTouchEfiVariables = true;
        timeout = 1;
      };
    };

    stylix.targets.limine.imageScalingMode.enable = false;

    environment.systemPackages = [
      pkgs.sbctl
    ];

    services.bootvine = {
      kmscon.enable = true;
      enable = true;
    };

    services.kmscon = {
      useXkbConfig = true;
      config.font-size = lib.mkForce kmsconFontSize;
    };
  };
}
