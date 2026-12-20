{
  flake.modules.nixos."fs-earendel" = {
    fileSystems."/" = {
      device = "/dev/disk/by-label/NIX_BTRFS";
      fsType = "btrfs";
      options = ["compress=zstd" "subvol=@"];
    };

    fileSystems."/home" = {
      device = "/dev/disk/by-label/NIX_BTRFS";
      fsType = "btrfs";
      options = ["compress=zstd" "subvol=@home"];
    };

    fileSystems."/.snapshots" = {
      device = "/dev/disk/by-label/NIX_BTRFS";
      fsType = "btrfs";
      options = ["compress=zstd" "subvol=@snapshots"];
    };

    fileSystems."/swap" = {
      device = "/dev/disk/by-label/NIX_BTRFS";
      fsType = "btrfs";
      options = ["noatime" "subvol=@swap"];
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/NIX_BOOT";
      fsType = "vfat";
      options = ["fmask=0022" "dmask=0022"];
    };

    swapDevices = [];
  };
}
