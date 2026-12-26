{
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    options.mods.server.adguard = {
      enable = lib.mkEnableOption "adguard";
    };

    config = lib.mkIf config.mods.server.adguard.enable {
      services.adguardhome = {
        enable = true;
        openFirewall = true;
        port = 3000;
        settings = {
          dns = {
            upstream_dns = [
              "9.9.9.9"
              "1.1.1.1"
              "[/fritz.box/]192.168.178.1"
            ];
          };
          filtering = {
            protection_enabled = true;
            filtering_enabled = true;
            parental_enabled = false;
          };
          filters =
            map (url: {
              enabled = true;
              url = url;
            }) [
              "https://adguardteam.github.io/HostlistsRegistry/assets/filter_11.txt"
              "https://adguardteam.github.io/HostlistsRegistry/assets/filter_9.txt"
              "https://adguardteam.github.io/HostlistsRegistry/assets/filter_24.txt"
              "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt"
              "https://adguardteam.github.io/HostlistsRegistry/assets/filter_53.txt"
              "https://adguardteam.github.io/HostlistsRegistry/assets/filter_49.txt"
            ];
        };
      };
    };
  };
}
