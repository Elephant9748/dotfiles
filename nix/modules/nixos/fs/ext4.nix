{
  flake.modules.nixos.ext4 = {
    fileSystems."/" = {
      device = "/dev/mapper/vg_nix-nix_root";
      fsType = "ext4";
    };

    # fileSystems."/boot" =
    #   { device = "/dev/disk/by-uuid/A3C6-0817";
    #     fsType = "vfat";
    #     options = [ "fmask=0022" "dmask=0022" ];
    #   };

    fileSystems."/boot" = {
      device = "/dev/disk/by-label/EFI_BOOT";
      fsType = "vfat";
      options = ["fmask=0022" "dmask=0022"];
    };

    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 4 * 1024;
      }
    ];
  };
}
