{
  flake.genServices.service = userService: hostService: {
    flake.modules.nixos."services-vm-zfs-${hostService}" = {pkgs, ...}: {
      services = {
        openssh = {
          enable = true;
          ports = [22];
          settings = {
            PermitRootLogin = "no";
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            AllowUsers = ["${userService}"];
          };
        };
        xserver.enable = false;
        udisks2 = {
          enable = true;
          package = pkgs.udisks;
        };
      };
    };
    flake.modules.nixos."services-vm-btrfs-${hostService}" = {pkgs, ...}: {
      services = {
        openssh = {
          enable = true;
          ports = [22];
          settings = {
            PermitRootLogin = "no";
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            AllowUsers = ["${userService}"];
          };
        };
        xserver.enable = false;
        udisks2 = {
          enable = true;
          package = pkgs.udisks;
        };
      };
    };
    flake.modules.nixos."services-netbook-${hostService}" = {pkgs, ...}: {
      services = {
        openssh = {
          enable = true;
          ports = [22];
          settings = {
            PermitRootLogin = "no";
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            AllowUsers = ["${userService}"];
          };
        };
        xserver.enable = false;
        udisks2 = {
          enable = true;
          package = pkgs.udisks;
        };
      };
    };
    flake.modules.nixos."services-pc-${hostService}" = {pkgs, ...}: {
      services = {
        openssh = {
          enable = true;
          ports = [22];
          settings = {
            PermitRootLogin = "no";
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            AllowUsers = ["${userService}"];
          };
        };
        xserver.enable = false;
        udisks2 = {
          enable = true;
          package = pkgs.udisks;
        };
      };
    };
    flake.modules.nixos."services-${hostService}" = {pkgs, ...}: {
      services = {
        openssh = {
          enable = true;
          ports = [22];
          settings = {
            PermitRootLogin = "no";
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            AllowUsers = ["${userService}"];
          };
        };
      };
    };
  };
}
