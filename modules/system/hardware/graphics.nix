{
  flake.modules.nixos.default = {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
