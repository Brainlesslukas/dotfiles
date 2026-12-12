{inputs, ...}: {
  flake.modules.nixos.default = {
    imports = [inputs.nix-snapd.nixosModules.default];
    services.snap.enable = false;
  };
}
