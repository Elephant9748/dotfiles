{
  flake.modules.nixos."intel-gpu" = {pkgs, ...}: {
    # Intel graphic on cpu
    hardware.graphics.extraPackages = with pkgs; [
      intel-compute-runtime-legacy1
      intel-vaapi-driver
      libva-vdpau-driver
    ];
  };
}
