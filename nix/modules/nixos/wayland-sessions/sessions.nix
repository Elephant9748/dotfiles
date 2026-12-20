{inputs, ...}: {
  flake.modules.nixos.wayland-sessions = {
    imports = [
      inputs.mangowm.nixosModules.mango
    ];
    programs = {
      # mangowm so we cant list wayland-session directory
      mango.enable = true;
      # mango = {
      #         enable = true;
      #         package = inputs.mangowm.packages.${pkgs.stdenv.hostPlatform.system}.mango;
      # };
      # hyprland so we cant list wayland-session directory
      hyprland.enable = true;
      # hyprland = {
      #         enable = true;
      #         # package = inputs.hypr.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      #         # portalPackage = inputs.hypr.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
      # };
    };
  };
}
