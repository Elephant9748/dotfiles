{
  description = "Nixos Earendel";

  outputs = {flake-parts, ...} @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);

  inputs = {
    # STABLE
    # --------------------------------------------------------------
    # nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.11";

    # home-manager = {
    #        url = "github:nix-community/home-manager/release-27.11";
    #        inputs.nixpkgs.follows = "nixpkgs"; }; --------------------------------------------------------------

    # UNSTABLE
    # --------------------------------------------------------------
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # --------------------------------------------------------------

    # Overlays / Another source
    # --------------------------------------------------------------
    # hypr = {
    #   # url = "github:hyprwm/Hyprland?submodule=1";
    #   url = "github:hyprwm/Hyprland?rev=64962f89e48a1b50214dd3eeb001aa1cc010ff25&submodule=1";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # overlays
    # rust-overlay = {
    #   url = "github:oxalica/rust-overlay";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    neovim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # mangoWM
    mangowm = {
      url = "github:mangowm/mango/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # waybar from source
    waybar-git = {
      url = "github:Alexays/Waybar";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # sddm backgrounds and font path
    sddm-backgrounds = {
      url = "path:../configs/sddm/sddm-astronaut-theme/Backgrounds/1.png";
      flake = false;
    };
    font-sddm-manual = {
      url = "path:../configs/sddm/sddm-astronaut-theme/Fonts";
      flake = false;
    };

    # firefox userchrome css
    firefox-userchrome-css = {
      url = "path:../configs/.mozilla/firefox/chrome/userChrome.css";
      flake = false;
    };

    # paperpass = {
    #         url = "git+https://codeberg.org/rigel254/paperpass.git?ref=main";
    #         inputs.nixpkgs.follows = "nixpkgs";
    # };

    # populate index database manual inside dotfiles/bins/nix/nix-index-manual
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # --------------------------------------------------------------

    # rpi & other nixos-hardware
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # formatter
    alejandra = {
      url = "github:kamadorueda/alejandra/6.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # dendritic
    import-tree = {
      url = "github:denful/import-tree";
    };
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };
}
