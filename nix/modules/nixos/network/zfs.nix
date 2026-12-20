{
  config,
  lib,
  ...
}: {
  config.flake.genNetworkZfs."network-zfs" = {hostname}: {
    flake.modules.nixos."network-zfs-${hostname}" = {
      networking.hostName = "${hostname}";
      networking.hostId = "8425e349";

      # Configure network connections interactively with nmcli or nmtui.
      networking.networkmanager.enable = true;
      networking.firewall.enable = false;
    };
  };
}
