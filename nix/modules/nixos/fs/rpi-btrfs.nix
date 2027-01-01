{
  flake.modules.nixos."rpi-btrfs" = {lib, ...}: {
    fileSystems = lib.mkForce {
      "/" = {
        device = "/dev/disk/by-label/NIX_BTRFS";
        fsType = "btrfs";
        options = ["subvol=@" "compress=zstd"];
      };
      "/home" = {
        device = "/dev/disk/by-label/NIX_BTRFS";
        fsType = "btrfs";
        options = ["subvol=@home" "compress=zstd"];
      };

      "/.snapshots" = {
        device = "/dev/disk/by-label/NIX_BTRFS";
        fsType = "btrfs";
        options = ["subvol=@snapshots" "compress=zstd"];
      };

      "/swap" = {
        device = "/dev/disk/by-label/NIX_BTRFS";
        fsType = "btrfs";
        options = ["subvol=@swap" "noatime"];
      };

      "/boot" = {
        device = "/dev/disk/by-label/EFI_NIX";
        fsType = "vfat";
        options = ["fmask=0022" "dmask=0022"];
      };
    };

    swapDevices = [
      {
        device = "/swap/swapfile";
        size = 4 * 1024;
      }
    ];
  };
}
