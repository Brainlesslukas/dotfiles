{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: let
    enabledMonitors = lib.filter (m: m.enabled) config.mods.desktop.monitors;
    videoParams = map (
      m: "video=${m.name}:${toString m.width}x${toString m.height}@${toString m.refreshRate}"
    ) enabledMonitors;
  in {
    boot = {
      kernelParams = [
        "quiet"
        "splash"
        "loglevel=3"
        "intremap=on"
        "boot.shell_on_fail"
        "udev.log_priority=3"
        "rd.systemd.show_status=auto"
        "rd.udev.log_priority=3"
        "vt.global_cursor_default=0"
      ] ++ videoParams;
      consoleLogLevel = 3;
      kernelPackages = pkgs.linuxPackagesFor (
        pkgs.linux_zen.override {
          argsOverride = rec {
            src = pkgs.fetchFromGitHub {
              owner = "zen-kernel";
              repo = "zen-kernel";
              rev = "v${version}";
              hash = "sha256-pRyeC6KbFWDz3unnbAyLSEdizv2/504hjQvmE+4uhoc=";
            };
            version = "7.2.15-zen1";
            modDirVersion = version;
          };
        }
      );
    };
  };
}
