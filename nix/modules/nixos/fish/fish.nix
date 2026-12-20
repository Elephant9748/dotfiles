{
  flake.genFishShell.fish = {userfish}: {
    flake.modules.nixos."fish-${userfish}" = {pkgs, ...}: {
      programs = {
        fish = {
          enable = true;
          package = pkgs.fish;
          # loginShellInit = ''
          #        if test (tty) = "/dev/tty1"; and test -z "$WAYLAND_DISPLAY"; and test -n "$XDG_VTNR"; and test "$XDG_VTNR" -eq 1
          #                exec start-hyprland
          #                # mangowm
          #                # set -gx WLR_NO_HARDWARE_CURSORS 1 # for vm pointer mouse upside down
          #                # exec mango
          #        end
          #    '';
        };
      };
      users = {
        users.root = {
          useDefaultShell = true;
          shell = pkgs.fish;
        };
        users.${userfish} = {
          shell = pkgs.fish;
          useDefaultShell = true;
        };
      };
    };
  };
}
