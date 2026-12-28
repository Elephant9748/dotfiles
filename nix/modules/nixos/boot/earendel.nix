{
  flake.modules.nixos.earendel = {
    # Use latest kernel.
    # boot.kernelPackages = pkgs.linuxPackages_rpi4;

    # Use the systemd-boot EFI boot loader.
    boot = {
      extraModulePackages = [];
      kernelModules = [];
      loader = {
        grub.enable = false;
        generic-extlinux-compatible.enable = true;
      };
      initrd = {
        luks.devices.NIX_LUKS = {
          device = "/dev/disk/by-label/NIX_LUKS";
          allowDiscards = true;
        };
        availableKernelModules = [
          "xhci_pci"
          "usbhid"
          "usb_storage"
        ];
        kernelModules = [];
        # network = {
        #   enable = true;
        #   ssh = {
        #     enable = true;
        #     port = 22;
        #     authorizedKeys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEiAmmDigF8/qT06o2mQ1HVbJ9QCyxp/v7uRZxlBYMpb brandon.earendel"];
        #     # need to execute so ssh can start in initrd -->
        #     # mkdir -p /etc/secrets/initrd
        #     # ssh-keygen -t mldsa44-ed25519 -a 100 -N "" -f /mnt/etc/secrets/initrd/ssh_host_mldsa44_key
        #     # hostKeys = ["/etc/secrets/initrd/ssh_host_mldsa44_key"];
        #     # shell = "/usr/bin/systemd-tty-ask-password-agent";
        #   };
        # };
        # systemd.users.root.shell = "/usr/bin/systemd-tty-ask-password-agent";
      };
      kernelParams = [
        # "quiet"
        "loglevel=3"
        "ip=dhcp"
      ];
    };
  };
}
