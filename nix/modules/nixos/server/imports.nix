{config, ...}: {
  flake.modules.nixos.server = {pkgs, ...}: {
    imports = with config.flake.modules.nixos; [
      console
      locale
      gnupg
      security-server
      timezone
      nix-settings
      nix-index
    ];

    # packages in server
    environment.systemPackages = with pkgs; [
      # home-manager
      gnupg
      git
      procps
      pciutils
      lsb-release
      neovim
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
      e2fsprogs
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
