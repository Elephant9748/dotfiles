{lib, ...}: {
  config.flake.bootRegular.normal = {
    username,
    sshAuth,
  }: {
    flake.modules.nixos."boot-regular-${username}" = {pkgs, ...}: {
      # Use latest kernel.
      boot.kernelPackages = pkgs.linuxPackages_latest;
      boot.kernelModules = ["kvm-intel"];
      boot.extraModulePackages = [];
      # Use the systemd-boot EFI boot loader.
      boot = {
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
          luks.devices.NIX_LUKS = {
            device = "/dev/disk/by-label/NIX_LUKS";
            allowDiscards = true;
          };
          availableKernelModules = [
            "ahci"
            "xhci_pci"
            "virtio_pci"
            "sr_mod"
            "virtio_blk"
            # "r8169"
          ];
          kernelModules = ["dm-snapshot"];
          network = {
            enable = true;
            ssh = {
              enable = true;
              port = 22;
              authorizedKeys = sshAuth;
              # authorizedKeys = [''command="systemctl default" ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAx81Jye+p40LKd6KEEKZCcUNAvU46GDUJEIwOPCSBFRiMbDgd2vpeIxKMrVx3cnK/rJq9nd2yqMwlBMbrD8vJUQxmVKKMiuqsiMRiFbH0sg3SN2TpaqNir9Toub5650RYfJVEmGUyhAvkWetSqrIWPJUKFQd4+Thfujan0oYffr7S2bYbwhdFRXY+Z1V1FSynoPJiBKbMlEtP1H+3IhKGhcVTq3LJd85cj4sBDqQbAGkkhEbJLO3wVeAUPy1i5Th78udiLeDUp9TZQIrjtlhwrBiN2GhHLDWhgOCVKncArKgssLJXNtSmzxyX0A5dxwmrQHrRJH8HgWa9pDCbIj4B+d+C+dLr2/S44hlEKUY3qVeO8SKXLOq4L486LiTk0MHzgGaXRmlRUeZPBVTBr00gNV9eBQY4YqO7/QSf/tvbyYJPJ51yV1xkQ+DG1oPxjIjk07VWbtZOXAqoSY8FoMbZyw2Z8cFTU3NKmd0LjeDwurX6RpYUMypdC49InG8x98F5mFSVr4i4v8zIq99/ld+zGrzDfh9QOMHjkHXsQIXrZOTxub+V46sr+gKuwX7Eop11+lK4CZFGFnj4PGvL582r7TjhqGxNJ9vhI0W+SGBoWDRBXPYUObjP219Idx+2gfkn6H9gxRpXaS4dkCHimwOLWtqT9Q+FtY98igb7TuAOoxjVrrztKfb/7nMaNW81TOFoBzjk30dXz+eJOCJhIF/2Frym9ozPwhHlBTZKeP2v189drELJHUFWAtrHisPlKIV03M8uHNUYDvcYloIUIcn6T8/J+Fkxy0SLDXgbT1ca50rNRMFHzB1HMsFKMl0sr4ZFB/+I4UZvRl44VW45nBreTQ7XciHXAFHE3z9uNEl4J+wMqQTrCkSRB0dGFibn0vV21dtjiVS0803MFnj4MQq8VAdPhxqxGWGF3iCK80I+h62g+p/yhi0y/BWMV0onCYCYXI6igpkH5jhHnPRAxsMxacP4M/Qac1PwvdtVAd2b8aGuGxfNwHB1V65MXvzoanrflW6b5EZlU3ZK1/g+NHdk9UnoBGLMQnVHjTXkBJCRAMZY14mlE+VBI0MRVTgflWDYZjUr/SC+toqLN0X4rogwY9YcDkC6MmJ1BczuWV6rR6Px2VOSkAzsO4g79PmX8YjEcKZc0+UkAa2lsRlnBBiNgCR3ND5eTEOb7NOpecMmYEvLM4nWCTQKOVUNncdXtf2yb0qC8iYhcUZXPWI6yOi91KQWP7nhrUt6uort+pxZA7rDkJNbBnaSo+yKqG6nKa+kY1URzLqf4nECWBf3e5zaTw1Mj4ld7dIQJ+2P5aai9s4XFyMXfOf8ftkBdrnC8YbDP2TkFAMeqEyKLNDogW+WAiwPVlD1t/HuWV4oO9rqG4oCQlevXoN5VLgCM4wkOWLopchbxrpDszRgpNG9J5JSj+o8fqwBwj50ElK3N+zDj3WtAwJXCyppd3dG+QV8oWLxCPUTMKaYAkXet8rOZkm1zan875HWkO6A6I5G6lSCc0wUPqhILCcGcSwvaNK/OPmA4uLZ6gHExY/DmBhNDjzfqC35UwfIgyJr3kxHdmUXY4JYY+IR4E0qvYlWr88NDI5t2EXJUpgeQcWa2SOD+6WP9Eag8LJYSRF0r6JPwPdD+idUrTopvXIuHDOFh49xGBczF8ptvWBGSWF7Mytt2tmFvkBFuIuXqo0yzuBr9vbJX+Wxk80CYbMp/dQ607uleITyB4FfKNOoW5ub1iFItIYqj53pNIZAe8zpL7jdWzVdWhTJ19XqYngd3XehtuPyJ4z4 vm.nix''];
              # need to execute so ssh can start in initrd -->
              # mkdir -p /etc/secrets/initrd
              # ssh-keygen -t mldsa44-ed25519 -a 100 -N "" -f /mnt/etc/secrets/initrd/ssh_host_mldsa44_key
              hostKeys = ["/etc/secrets/initrd/ssh_host_mldsa44_key"];
              # shell = "/usr/bin/systemd-tty-ask-password-agent";
            };
          };
          systemd = {
            # network = {
            #   enable = true;
            #   networks."10-enp2s0" = {
            #     enable = true;
            #     # can also be the "altname" in the `ip addr` output, often in the form "enpXsY" instead of "eth0":
            #     matchConfig.Name = "enp2s0";
            #     networkConfig.DHCP = "ipv4";
            #     # address = [
            #     #   "192.168.122.237/24"
            #     # ];
            #     # routes = [
            #     #   {Gateway = "192.168.122.1";}
            #     # ];
            #     # Wait until network interfaces have a routable address
            #     # https://wiki.archlinux.org/title/Systemd-networkd
            #     linkConfig.RequiredForOnline = "routable";
            #   };
            # };
            users.root.shell = "/usr/bin/systemd-tty-ask-password-agent";
          };
        };
        kernelParams = [
          # "quiet"
          "loglevel=3"
          "randomize_kstack_offset=on"
          "vsyscall=none"
          "ip=dhcp"
          # "ip=::::${lib.hostName}::dhcp"
          # "rd.systemd.debug_shell=1"
        ];
      };
    };
  };
}
