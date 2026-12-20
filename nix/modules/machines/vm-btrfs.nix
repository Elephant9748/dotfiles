{
  config,
  lib,
  ...
}: let
  user = "rigel";
  hostname = "Eridani";
  sshauth = [
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAx81Jye+p40LKd6KEEKZCcUNAvU46GDUJEIwOPCSBFRiMbDgd2vpeIxKMrVx3cnK/rJq9nd2yqMwlBMbrD8vJUQxmVKKMiuqsiMRiFbH0sg3SN2TpaqNir9Toub5650RYfJVEmGUyhAvkWetSqrIWPJUKFQd4+Thfujan0oYffr7S2bYbwhdFRXY+Z1V1FSynoPJiBKbMlEtP1H+3IhKGhcVTq3LJd85cj4sBDqQbAGkkhEbJLO3wVeAUPy1i5Th78udiLeDUp9TZQIrjtlhwrBiN2GhHLDWhgOCVKncArKgssLJXNtSmzxyX0A5dxwmrQHrRJH8HgWa9pDCbIj4B+d+C+dLr2/S44hlEKUY3qVeO8SKXLOq4L486LiTk0MHzgGaXRmlRUeZPBVTBr00gNV9eBQY4YqO7/QSf/tvbyYJPJ51yV1xkQ+DG1oPxjIjk07VWbtZOXAqoSY8FoMbZyw2Z8cFTU3NKmd0LjeDwurX6RpYUMypdC49InG8x98F5mFSVr4i4v8zIq99/ld+zGrzDfh9QOMHjkHXsQIXrZOTxub+V46sr+gKuwX7Eop11+lK4CZFGFnj4PGvL582r7TjhqGxNJ9vhI0W+SGBoWDRBXPYUObjP219Idx+2gfkn6H9gxRpXaS4dkCHimwOLWtqT9Q+FtY98igb7TuAOoxjVrrztKfb/7nMaNW81TOFoBzjk30dXz+eJOCJhIF/2Frym9ozPwhHlBTZKeP2v189drELJHUFWAtrHisPlKIV03M8uHNUYDvcYloIUIcn6T8/J+Fkxy0SLDXgbT1ca50rNRMFHzB1HMsFKMl0sr4ZFB/+I4UZvRl44VW45nBreTQ7XciHXAFHE3z9uNEl4J+wMqQTrCkSRB0dGFibn0vV21dtjiVS0803MFnj4MQq8VAdPhxqxGWGF3iCK80I+h62g+p/yhi0y/BWMV0onCYCYXI6igpkH5jhHnPRAxsMxacP4M/Qac1PwvdtVAd2b8aGuGxfNwHB1V65MXvzoanrflW6b5EZlU3ZK1/g+NHdk9UnoBGLMQnVHjTXkBJCRAMZY14mlE+VBI0MRVTgflWDYZjUr/SC+toqLN0X4rogwY9YcDkC6MmJ1BczuWV6rR6Px2VOSkAzsO4g79PmX8YjEcKZc0+UkAa2lsRlnBBiNgCR3ND5eTEOb7NOpecMmYEvLM4nWCTQKOVUNncdXtf2yb0qC8iYhcUZXPWI6yOi91KQWP7nhrUt6uort+pxZA7rDkJNbBnaSo+yKqG6nKa+kY1URzLqf4nECWBf3e5zaTw1Mj4ld7dIQJ+2P5aai9s4XFyMXfOf8ftkBdrnC8YbDP2TkFAMeqEyKLNDogW+WAiwPVlD1t/HuWV4oO9rqG4oCQlevXoN5VLgCM4wkOWLopchbxrpDszRgpNG9J5JSj+o8fqwBwj50ElK3N+zDj3WtAwJXCyppd3dG+QV8oWLxCPUTMKaYAkXet8rOZkm1zan875HWkO6A6I5G6lSCc0wUPqhILCcGcSwvaNK/OPmA4uLZ6gHExY/DmBhNDjzfqC35UwfIgyJr3kxHdmUXY4JYY+IR4E0qvYlWr88NDI5t2EXJUpgeQcWa2SOD+6WP9Eag8LJYSRF0r6JPwPdD+idUrTopvXIuHDOFh49xGBczF8ptvWBGSWF7Mytt2tmFvkBFuIuXqo0yzuBr9vbJX+Wxk80CYbMp/dQ607uleITyB4FfKNOoW5ub1iFItIYqj53pNIZAe8zpL7jdWzVdWhTJ19XqYngd3XehtuPyJ4z4 vm.nix
"
  ];
  hash1 = "$6$OTInGsyHpymBv5ln$Cn1tdtupZ4.tzAhPQBPzjWgQ0TkMICE7jgpJDA6r6pToMCf7/VklpTLhfzFJF1tZn53/8kRLliLDH3a/2lGL.1";
  hash2 = "$6$OTInGsyHpymBv5ln$Cn1tdtupZ4.tzAhPQBPzjWgQ0TkMICE7jgpJDA6r6pToMCf7/VklpTLhfzFJF1tZn53/8kRLliLDH3a/2lGL.1";
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines."vm-btrfs" = {};

  flake.modules.nixos."vm-btrfs" = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        btrfs
        # server
        desktop
        graphics
        pkgs-vm
      ]
      ++ [(modulesPath + "/profiles/qemu-guest.nix")];
  };

  flake.modules.nixos."machine_vm-btrfs" = let
    # auto generate modules
    cfgParams = {
      "network-${hostname}" = config.flake.genNetwork.network {hostname = hostname;};
      "${user}" = config.flake.genUsers.user {
        username = user;
        rootHash = hash1;
        userHash = hash2;
      };
      "home-manager-${hostname}" = config.flake.genHomeManager.manager {
        userHomeManager = user;
        hostHomeManager = hostname;
        fullHome = true;
        versionHome = config.nixosMachines."vm-btrfs".version;
      };

      "boot-regular-${user}" = config.flake.bootRegular.normal {
        username = user;
        sshAuth = sshauth;
      };
      "ssh-${user}" = config.flake.genSSH.ssh {
        userssh = user;
        sshAuth = sshauth;
      };
      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-vm-btrfs-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        vm-btrfs
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."vm-btrfs".version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
