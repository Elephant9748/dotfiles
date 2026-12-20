{lib, ...}: {
  config.flake.bootNetbook.netbook = {hostNetbook}: {
    flake.modules.nixos."boot-netbook-${hostNetbook}" = {pkgs, ...}: {
      # Use latest kernel.
      boot.kernelPackages = pkgs.linuxPackages_latest;
      boot.initrd.availableKernelModules = ["ahci" "xhci_pci" "ehci_pci" "usb_storage" "sd_mod"];
      boot.initrd.kernelModules = ["dm-snapshot"];
      boot.kernelModules = [];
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
        # initrd.luks.devices.Nix-Luks-e1aaf288 = {
        # 	device = "/dev/disk/by-uuid/e1aaf288-17ca-49e9-a91b-afaade4506c9";
        # 	allowDiscards = true;
        # };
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
