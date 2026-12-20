{config, ...}: {
  flake.modules.nixos.desktop = {pkgs, ...}: {
    imports = with config.flake.modules.nixos; [
      console
      locale
      security-desktop
      timezone
      nix-settings
      nix-index
      gnupg
      neovim
      gnome
      thunar
      wayland-sessions
      appimage
      display-manager
      # compositor # <- this contains cosmic
      nixpkgs-config
      appimage
    ];

    # packages in desktop
    environment.systemPackages = with pkgs; [
      # home-manager
      gnupg
      git
      procps
      pciutils
      lsb-release
      vim
      # neovim
      ripgrep
      fd
      jq
      bottom
      bat
      openssh
      eza
      gettext
      ninja
      meson
      curl
      gnumake
      gcc
      wget
      unzip
      zip
      fzf
      just
      # glaze
      comma
      rustnet
    ];

    # environment variables
    environment = {
      pathsToLink = ["/share/applications" "/share/xdg-desktop-portal"];
      variables = {
        # WLR_NO_HARDWARE_CURSORS = "1";
        # GSETTINGS_SCHEMA_DIR = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
      };
    };
  };
}
