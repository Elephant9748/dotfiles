{
  flake.modules.homeManager.xdg = {pkgs, ...}: {
    xdg.portal = {
      enable = true;
      config = {
        common = {
          default = [
            "hyprland"
            "gtk"
          ];
          "org.freedesktop.impl.portal.FileChooser" = "thunar";
        };
      };
      extraPortals = with pkgs; [
        # hypr.packages.${system}.xdg-desktop-portal-hyprland
        xdg-desktop-portal-hyprland
        xdg-desktop-portal-gnome
        xdg-desktop-portal-gtk
        xdg-desktop-portal
      ];
    };
  };
}
