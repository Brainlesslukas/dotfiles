{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    imports = [
      inputs.tangled.nixosModules.knot-rs
      inputs.sops-nix.nixosModules.sops
    ];

    options.mods.server.knot = {
      enable = lib.mkEnableOption "knot repository";
    };

    config = lib.mkIf config.mods.server.knot.enable {
      sops.secrets."knot/knot_master_key" = {
        sopsFile = ../../secrets/knot.yaml;
      };

      sops.templates."knot.env" = {
        content = ''
          KNOT_MASTER_KEY=${config.sops.placeholder."knot/knot_master_key"}
        '';
      };

      services.tangled.knot-rs = {
        enable = true;
        environmentFile = config.sops.templates."knot.env".path;
        settings = {
          server = {
            listen_addr = "0.0.0.0:5555";
            hostname = "knot.brainlesslukas.com";
            admins = ["did:plc:omewntmdngc5idwit36ef3xu"];
          };
          atproto.plc_directory = "https://plc.directory";
          lfs.store_path = "/var/lib/knot/lfs";
          contact.email = "hello@brainlesslukas.com";
        };
      };
    };
  };
}
