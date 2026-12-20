{
  flake.modules.nixos."pkgs-vm" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # virtiofs mount
      guestfs-tools
      virtiofsd
    ];
  };
}
