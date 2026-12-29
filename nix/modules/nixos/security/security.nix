{
  config,
  lib,
  ...
}: {
  flake.modules.nixos."security-server" = {
    security = {
      sudo = {
        enable = true;
        extraRules = [
          {
            groups = ["sudo"];
            host = "ALL";
            runAs = "ALL:ALL";
            commands = [
              {
                command = "ALL";
              }
            ];
          }
        ];
      };
    };
  };
  flake.modules.nixos."security-desktop" = {
    security = {
      sudo = {
        enable = true;
        extraRules = [
          {
            groups = ["sudo"];
            host = "ALL";
            runAs = "ALL:ALL";
            commands = [
              {
                command = "ALL";
              }
            ];
          }
        ];
      };
      polkit = {
        enable = true;
        enablePkexecWrapper = true;
      };
    };
  };
}
