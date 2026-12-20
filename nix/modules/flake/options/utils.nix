{lib, ...}: let
  inherit (lib) types mkOption hostName;
in {
  options.flake.genNetwork = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };
  options.flake.genNetworkZfs = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };

  options.flake.genHomeManager = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };

  options.flake.bootZfs = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };

  options.flake.bootRegular = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };
  options.flake.bootPc = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };
  options.flake.bootNetbook = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
  };
}
