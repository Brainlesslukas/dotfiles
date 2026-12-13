{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: let
    enabledMonitors = lib.filter (m: m.enabled) config.mods.desktop.monitors;
    videoParams =
      map (
        m: "video=${m.name}:${toString m.width}x${toString m.height}@${toString m.refreshRate}"
      )
      enabledMonitors;
  in {
    boot = {
      kernelParams =
        [
          "quiet"
          "splash"
          "loglevel=3"
          "intremap=on"
          "boot.shell_on_fail"
          "udev.log_priority=3"
          "rd.systemd.show_status=auto"
          "rd.udev.log_priority=3"
          "vt.global_cursor_default=0"
        ]
        ++ videoParams;
      consoleLogLevel = 3;
      kernelPackages = pkgs.linuxPackages_zen;
    };
  };
}
