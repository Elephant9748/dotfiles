{
  config,
  lib,
  ...
}: {
  config.flake.genNetwork.network = {hostname}: {
    flake.modules.nixos."network-${hostname}" = {
      networking.hostName = "${hostname}";

      # Configure network connections interactively with nmcli or nmtui.
      networking.networkmanager.enable = true;
      networking.firewall.enable = false;
    };
  };
}
