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
  in {
    imports = [inputs.bootvine.nixosModules.default];

    boot = {
      tmp.cleanOnBoot = true;
      loader = {
        limine = {
          enable = true;
          secureBoot.enable = false;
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
      config.font-size = lib.mkForce 16;
    };
  };
}
