{
  flake.modules.nixos.gnome = {
    programs = {
      gnome-disks.enable = true;
    };
  };
}
