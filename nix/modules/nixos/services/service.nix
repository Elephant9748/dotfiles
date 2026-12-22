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
        logind = {
          settings.Login.HandleLidSwitch = "ignore";
        };
        pipewire = {
          enable = true;
          pulse.enable = true;
        };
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
        pipewire = {
          enable = true;
          pulse.enable = true;
        };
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
