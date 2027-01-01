{
  inputs,
  config,
  lib,
  ...
}: let
  inherit (config.flake.params."rpi4-image") user hostname sshauth hash1 hash2 ssid_name ssid_pass;
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  # Dont need this for building sdImage
  nixosMachines."rpi4-image" = {};

  flake.modules.nixos."rpi4-image" = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        rpi-btrfs
        server
      ]
      ++ [
        "${modulesPath}/installer/sd-card/sd-image-aarch64.nix"
        inputs.nixos-hardware.nixosModules.raspberry-pi-4

        {
          hardware.raspberry-pi.firmware.uboot.enable = true;
          boot = {
            supportedFilesystems = {
              zfs = lib.mkForce false;
              btrfs = true;
              vfat = true;
            };
            initrd = {
              availableKernelModules = ["btrfs"];
            };
          };
          networking = {
            wireless = {
              enable = lib.mkForce false;
              iwd = {
                enable = true;
                settings = {
                  General = {
                    AddressRandomization = "network";
                    AddressRandomizationRange = "full";
                  };
                };
              };
            };
          };
          systemd.services.iwd-network = {
            description = "Provision iwd hidden network";
            after = ["iwd.service"];
            wantedBy = ["multi-user.target"];
            serviceConfig.ExecStart = ''
              mkdir -p /var/lib/iwd
              cat > /var/lib/iwd/${ssid_name}.psk <<EOF
              [Settings]
              Hidden=true
              AutoConnect=true
              [Security]
              PreSharedKey=${ssid_pass}
              EOF
            '';
          };
        }
      ];
  };

  flake.modules.nixos."machine_rpi4-image" = let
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
        fullHome = false;
        versionHome = config.nixosMachines."rpi4-image".version;
      };

      # "boot-regular-${user}" = config.flake.bootRegular.normal {
      #   username = user;
      #   sshAuth = sshauth;
      # };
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
        rpi4-image
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."rpi4-image".version}";
    nixpkgs.buildPlatform = lib.mkDefault "x86_64-linux";
    nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
  };
}
