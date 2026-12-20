{
  flake.modules.nixos.zfs = {
    # === ZFS CONFIGURE ===

    fileSystems."/" = {
      device = "rpool/ROOT/zfsroot";
      fsType = "zfs";
      options = ["zfsutil"];
    };

    fileSystems."/home" = {
      device = "rpool/HOME/zfshome";
      fsType = "zfs";
      options = ["zfsutil"];
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-label/EFI_BOOT";
      fsType = "vfat";
      options = ["fmask=0022" "dmask=0022"];
    };

    # Use swap partition
    swapDevices = [
      {
        device = "/dev/disk/by-label/NIX_SWAP";
      }
    ];
  };
}
