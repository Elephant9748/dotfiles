{config, ...}: {
  flake.modules.nixos.timezone = {
    # Set your time zone.
    time.timeZone = "Asia/Jakarta";
  };
}
