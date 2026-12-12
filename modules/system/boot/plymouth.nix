{
  flake.modules.nixos.default = {
    boot.plymouth.enable = false;
  };
}
