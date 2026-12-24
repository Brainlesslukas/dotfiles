{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    imports = [inputs.tangled.nixosModules.knot-rs];

    options.mods.services.knot = {
      enable = lib.mkEnableOption "knot repository";
    };

    config = lib.mkIf config.mods.services.knot.enable {
      services.tangled.knot-rs = {
        enable = true;
        environmentFile = "/etc/knot/knot.env";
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
