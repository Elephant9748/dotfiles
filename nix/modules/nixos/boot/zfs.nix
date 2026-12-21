# ZFS on Luks
# ---------------------
# boot.zfs.devNodes = "/dev/disk/by-id";
# boot.initrd.luks.devices.NIX_LUKS = {
#         device = "/dev/disk/by-label/NIX_LUKS";
#         allowDiscards = true;
# };
#
# ZFS native encryption
# ---------------------
# boot.zfs.devNodes = "/dev/disk/by-partuuid";

{lib, ...}: {
  config.flake.bootZfs.zfs = {
    username,
    sshAuth,
  }: {
    flake.modules.nixos."boot-zfs-${username}" = {
      pkgs,
      lib,
      ...
    }: let
      zfsCompatibleKernelPackages =
        lib.filterAttrs (
          name: kernelPackages:
            (builtins.match "linux_[0-9]+_[0-9]+" name)
            != null
            && (builtins.tryEval kernelPackages).success
            && (!kernelPackages.${pkgs.zfs.kernelModuleAttribute}.meta.broken)
        )
        pkgs.linuxKernel.packages;
      latestKernelPackage = lib.last (
        lib.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)) (
          builtins.attrValues zfsCompatibleKernelPackages
        )
      );
    in {
      # Use latest kernel.
      boot.kernelPackages = latestKernelPackage;
      boot.kernelModules = ["kvm-intel"];
      boot.extraModulePackages = [];

      # Use the systemd-boot EFI boot loader.
      boot = {
        supportedFilesystems = ["zfs"];
        zfs = {
          requestEncryptionCredentials = true;
          devNodes = "/dev/disk/by-partuuid";
        };
        loader = {
          # systemd-boot.enable = true;
          # systemd-boot.configurationLimit = 5;
          limine.enable = true;
          limine.maxGenerations = 5;
          efi.canTouchEfiVariables = true;
          # efi.efiSysMountPoint = "/boot/EFI";
          timeout = 2;
        };
        initrd = {
          # luks.devices.Nix-Luks-0fd9cedc = {
          # 	device = "/dev/disk/by-uuid/0fd9cedc-8210-47ea-a5fd-45a0b708eeb8";
          # 	allowDiscards = true;
          # };
          # luks.devices.NIX_LUKS = {
          #   device = "/dev/disk/by-label/NIX_LUKS";
          #   allowDiscards = true;
          # };
          availableKernelModules = [
            "ahci"
            "xhci_pci"
            "virtio_pci"
            "sr_mod"
            "virtio_blk"
            # "r8169"
          ];
          # kernelModules = ["dm-snapshot"];
          network = {
            enable = true;
            ssh = {
              enable = true;
              port = 22;
              authorizedKeys = sshAuth;
              # need to execute so ssh can start in initrd -->
              # mkdir -p /etc/secrets/initrd
              # ssh-keygen -t ed25519 -N "" -f /etc/secrets/initrd/ssh_host_ed25519_key
              hostKeys = ["/etc/secrets/initrd/ssh_host_ed25519_key"];
              # shell = "/usr/bin/systemd-tty-ask-password-agent";
            };
          };
          systemd.users.root.shell = "/usr/bin/systemd-tty-ask-password-agent";
        };
        kernelParams = [
          # "quiet"
          "loglevel=3"
          "randomize_kstack_offset=on"
          "vsyscall=none"
          "ip=dhcp"
        ];
      };
    };
  };
}
