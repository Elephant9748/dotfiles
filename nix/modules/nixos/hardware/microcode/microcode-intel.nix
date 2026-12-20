{
  config,
  lib,
  ...
}: {
  flake.modules.nixos."microcode-intel" = {
    # microcode
    hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
