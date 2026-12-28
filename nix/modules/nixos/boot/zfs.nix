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
{
  config.flake.bootZfs.zfs = {
    username,
    sshAuth,
    encryptNative,
    encryptLuks,
    noEncrypt,
  }: {
    flake.modules.nixos."boot-zfs-${username}" = {
      config,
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
      inherit (lib) mkIf types mkOption mkMerge;
      cfg = config.zfsDiskEnc;
    in {
      options.zfsDiskEnc = {
        native = mkOption {
          type = types.bool;
          default = false;
          description = "ZFS native encryption or else luks on zfs";
        };
        luks = mkOption {
          type = types.bool;
          default = false;
          description = "ZFS native encryption luks on zfs";
        };
        disable = mkOption {
          type = types.bool;
          default = false;
          description = "ZFS no encryption";
        };
      };

      # ZFS native encryption, luks on zfs and or without encryption
      config = mkMerge [
        (mkIf cfg.disable {
          boot.zfs.devNodes = "/dev/disk/by-partuuid";
        })
        (mkIf cfg.luks {
          boot.zfs.devNodes = "/dev/disk/by-id";
          boot.initrd.luks.devices.NIX_LUKS = {
            device = "/dev/disk/by-label/NIX_LUKS";
            allowDiscards = true;
          };
        })
        (mkIf cfg.native {
          boot.zfs.devNodes = "/dev/disk/by-partuuid";
          boot.zfs.requestEncryptionCredentials = true;
        })

        {
          # define local options here
          zfsDiskEnc = mkMerge [
            (mkIf encryptNative {
              native = true;
            })
            (mkIf encryptLuks {
              luks = true;
            })
            (mkIf noEncrypt {
              disable = true;
            })
          ];

          # Use latest kernel.
          boot.kernelPackages = latestKernelPackage;
          boot.kernelModules = ["kvm-intel"];
          boot.extraModulePackages = [];

          # Use the systemd-boot EFI boot loader.
          boot = {
            supportedFilesystems = ["zfs"];
            # zfs = {
            #   requestEncryptionCredentials = true;
            #   devNodes = "/dev/disk/by-partuuid";
            # };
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
                  # ssh-keygen -t mldsa44-ed25519 -a 100 -N "" -f /mnt/etc/secrets/initrd/ssh_host_mldsa44_key
                  hostKeys = ["/etc/secrets/initrd/ssh_host_mldsa44_key"];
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
        }
      ];
    };
  };
}
