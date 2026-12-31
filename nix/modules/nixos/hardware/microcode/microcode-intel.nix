{
  flake.modules.nixos."microcode-intel" = {
    config,
    lib,
    ...
  }: {
    # microcode
    hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
