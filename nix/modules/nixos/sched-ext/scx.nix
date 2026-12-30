# To check if running 
# -------------------------------------
# systemctl status scx_loader.service
# or 
# cat /sys/kernel/sched_ext/root/ops
# or
# cat /sys/kernel/sched_ext/state
# -------------------------------------

{
  flake.modules.nixos."sched-ext_rusty" = {pkgs, ...}: {
    # environment.systemPackages = with pkgs; [
    #   scx-loader
    # ];
    services.scx-loader.enable = true;
    # see other options: https://github.com/sched-ext/scx/blob/main/scheds/README.md
    services.scx-loader.config.default_sched = "scx_rusty";
    # boot.kernelPackages = pkgs.linuxPackages_latest;
  };
  flake.modules.nixos."sched-ext_bpfland" = {pkgs, ...}: {
    services.scx-loader.enable = true;
    services.scx-loader.config.default_sched = "scx_bpfland";
  };
  flake.modules.nixos."sched-ext_lavd" = {pkgs, ...}: {
    services.scx-loader.enable = true;
    services.scx-loader.config.default_sched = "scx_lavd";
  };
}
