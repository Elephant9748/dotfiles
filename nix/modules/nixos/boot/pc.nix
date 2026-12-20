{lib, ...}: {
  config.flake.bootPc.pc = {hostPc}: {
    flake.modules.nixos."boot-pc-${hostPc}" = {pkgs, ...}: {
      # Use latest kernel.
      boot.kernelPackages = pkgs.linuxPackages_latest;
      boot.initrd.availableKernelModules = ["ahci" "xhci_pci" "usbhid" "usb_storage" "sd_mod"];
      boot.initrd.kernelModules = ["dm-snapshot"];
      boot.kernelModules = ["kvm-intel"];
      boot.extraModulePackages = [];
      # Use the systemd-boot EFI boot loader.
      boot = {
        loader = {
          # systemd-boot.enable = true;
          # systemd-boot.configurationLimit = 3;
          limine.enable = true;
          limine.maxGenerations = 5;
          efi.canTouchEfiVariables = true;
          # efi.efiSysMountPoint = "/boot/EFI";
          timeout = 2;
        };
        initrd.luks.devices.Nix-Luks = {
          device = "/dev/disk/by-label/NIX_LUKS";
          allowDiscards = true;
        };
        kernelParams = [
          # "quiet"
          "loglevel=3"
          "randomize_kstack_offset=on"
          "vsyscall=none"
        ];
      };
    };
  };
}
