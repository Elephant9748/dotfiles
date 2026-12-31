{inputs, ...}: {
  flake.modules.homeManager.waybar = {pkgs, ...}: {
    home.file.".config/waybar/mango-config" = {
      source = ../../../configs/.config/waybar/nix/mango-config-nix;
      recursive = true;
    };

    home.file.".config/waybar/mango-style.css" = {
      source = ../../../configs/.config/waybar/nix/mango-style-nix.css;
      recursive = true;
    };

    home.file.".local/bin" = {
      source = ../../../bins/nix;
      recursive = true;
    };

    # config & style from dotfiles
    programs.waybar = {
      enable = true;
      package = pkgs.waybar;
      # package = inputs.waybar-git.packages.${pkgs.stdenv.hostPlatform.system}.default;
      # systemd.enable = true;
      style = builtins.readFile ../../../configs/.config/waybar/style.css;
      settings = {
        mainbar = {
          position = "bottom";
          "modules-left" = ["clock" "hyprland/workspaces"];
          "modules-center" = ["hyprland/window"];
          "modules-right" = [
            "network"
            "custom/weather"
            "custom/sched_ext"
            "custom/wall"
            "pulseaudio/slider"
            "pulseaudio"
            "custom/wall"
            "cpu"
            "memory"
            "custom/wall"
            "battery"
            "privacy"
            "tray"
          ];
          "hyprland/window" = {
            "format" = "{class}: {title}";
          };
          "hyprland/workspaces" = {
            "disable-scroll" = true;
            "all-outputs" = false;
            "format" = "{icon}";
            "sort-by-number" = true;
            "sort-by-name" = true;
            # "on-click" = "activate";
            "format-icons" = {
              "1" = "web";
              "2" = "code";
              "3" = "3";
              "4" = "4";
              "5" = "5";
              "6" = "6";
              "7" = "7";
              "urgent" = "";
              "focused" = "";
              "default" = "";
            };
            "persistent-workspaces" = {
              "1" = [];
              "2" = [];
              "3" = [];
              "4" = [];
              "5" = [];
              "6" = [];
              "7" = [];
            };
          };
          "pulseaudio/slider" = {
            "min" = 0;
            "max" = 145;
            "orientation" = "horizontal";
          };
          "custom/clock_manual" = {
            "exec" = "~/.local/bin/clock_manual_waybar";
            "interval" = 1;
          };
          "wlr/mode" = {
            "format" = "<span style=\"italic\">{}</span>";
          };
          "custom/weather" = {
            "exec" = "~/.local/bin/weather Cikalong-kulon";
            "return-type" = "json";
            "format" = "{} ";
            "tooltip" = true;
            "interval" = "7200";
          };
          "custom/sched_ext" = {
            "exec" = "~/.local/bin/sched_ext_info";
            "return-type" = "json";
            "format" = "{} ";
            "tooltip" = true;
            "interval" = "7200";
          };
          "custom/wall" = {
            "format" = "|";
            "tooltop" = false;
          };
          "custom/disk_home" = {
            "format" = "🏠 {} ";
            "interval" = 30;
            "exec" = "df -h --output=avail $HOME | tail -1 | tr -d ' '";
          };
          "custom/disk_root" = {
            "format" = "💽 {} ";
            "interval" = 30;
            "exec" = "df -h --output=avail / | tail -1 | tr -d ' '";
          };
          "temperature" = {
            "critical-threshold" = 80;
            "format" = "<span color='#e88939'>{icon}</span> {temperatureC}°C";
            "format-icons" = ["" "" ""];
          };
          "cpu" = {
            "format" = "{icon} {usage}%";
            "format-icons" = [
              "<span></span>"
              "<span color='#b57614'></span>"
              "<span color='#cc241d'></span>"
            ];
            "tooltip" = false;
            "states" = {
              "normal" = 0;
              "medium" = 50;
              "high" = 70;
            };
          };
          "memory" = {
            "format" = "{icon} {used:0.1f}G";
            "format-icons" = [
              "<span></span>"
              "<span color='#d65d0e'></span>"
              "<span color='#cc241d'></span>"
            ];
            "states" = {
              "normal" = 0;
              "medium" = 50;
              "high" = 70;
            };
          };
          "custom/mail" = {
            "format" = "📩{}";
            "interval" = 30;
            "exec" = "notmuch count tag:flagged OR tag:inbox AND NOT tag:killed";
          };
          "network" = {
            "family" = "ipv4";
            "format-wifi" = "<span color='#7c6f64'> </span> <span color='#3C3836'>{signalStrength}% {signaldBm}dBm</span> ";
            "format-ethernet" = "<span color='#7c6f64'>🖧 </span> <span color='#3C3836'>{ifname}</span> ";
            "format-linked" = "{ifname} (No IP) ";
            "format-disconnected" = "Disconnected ⚠";
            "format-alt" = "<span color='#3C3836'>{essid} {ifname}: {ipaddr}/{cidr}</span>";
            "interval" = 5;
          };
          "backlight" = {
            "format" = "{icon} {percent}%";
            "format-icons" = ["🔅" "🔆"];
          };
          "pulseaudio" = {
            "format" = "{icon} {volume}% {format_source}";
            "format-muted" = "🔇 {format_source}";
            "format-bluetooth" = "{icon} {volume}% {format_source}";
            "format-bluetooth-muted" = "🔇 {format_source}";
            "format-source" = "<span color='#525e5a'></span> {volume}%";
            "format-source-muted" = "<span color='#cc241d'></span>";
            "max-volume" = 145;

            "format-icons" = {
              "alsa_output.pci-0000_00_1f.3.analog-stereo" = [
                "<span color='#9d0006'> </span>"
                "<span color='#d65d0e'> </span>"
                "<span color='#b57614'> </span>"
                "<span color='#79740e'> </span>"
                "<span color='#427b58'> </span>"
                "<span color='#076678'> </span>"
                "<span color='#8f3f71'> </span>"
              ];
              "alsa_output.pci-0000_00_1f.3.hdmi-stereo" = [
                "<span color='#9d0006'> </span>"
                "<span color='#d65d0e'> </span>"
                "<span color='#b57614'> </span>"
                "<span color='#79740e'> </span>"
                "<span color='#427b58'> </span>"
                "<span color='#076678'> </span>"
                "<span color='#8f3f71'> </span>"
              ];
              "alsa_output.pci-0000_00_1b.0.analog-stereo" = [
                "<span color='#9d0006'> </span>"
                "<span color='#d65d0e'> </span>"
                "<span color='#b57614'> </span>"
                "<span color='#79740e'> </span>"
                "<span color='#427b58'> </span>"
                "<span color='#076678'> </span>"
                "<span color='#8f3f71'> </span>"
              ];
              "headphones" = "";
              "handsfree" = "";
              "headset" = "";
              "phone" = "";
              "portable" = "";
              "car" = "";
              "default" = ["🔈" "🔉" "🔊"];
            };
            "on-click-right" = "pavucontrol";
          };
          "clock" = {
            "interval" = 1;
            "format" = "⏲ {:%a %d %b %I:%M %p}";
            "tooltip-format" = "{:%Y-%m-%d | %H:%M:%S}";
            "timezone" = "Asia/Jakarta";
          };
          "battery" = {
            "states" = {
              "warning" = 20;
              "critical" = 10;
            };
            "format" = "<span color='#e88939'>{icon}</span> {capacity}% ({time})";
            "format-charging" = "<span color='#e88939'> </span>{capacity}%";
            "format-plugged" = "<span color='#e88939'>{icon} </span> {capacity}% ({time})";
            "format-icons" = [" " " " " " " " " "];
          };
          "battery#bat1" = {
            "bat" = "BAT1";
          };
          "idle_inhibitor" = {
            "format" = "<span color='#589df6'>{icon}</span>";
            "format-icons" = {
              "activated" = "";
              "deactivated" = "";
            };
            "on-click-right" = "wlrlock -eFfki ~/.config/lockscreen-origin.png";
          };
          "tray" = {
            "icon-size" = 12;
            "spacing" = 10;
          };
          "custom/media" = {
            "format" = "{icon} {}";
            "return-type" = "json";
            "max-length" = 40;
            "format-icons" = {
              "spotify" = "";
              "default" = "🎜";
            };
            "escape" = true;
            "exec" = "$HOME/.config/waybar/mediaplayer.py 2> /dev/null"; # Script in resources folder
          };
          "mpd" = {
            "format" = "{stateIcon} {consumeIcon}{randomIcon}{repeatIcon}{singleIcon}{artist} - {album} - {title} ({elapsedTime:%M:%S}/{totalTime:%M:%S}) ";
            "format-disconnected" = "Disconnected ";
            "format-stopped" = "{consumeIcon}{randomIcon}{repeatIcon}{singleIcon}Stopped ";
            "unknown-tag" = "N/A";
            "interval" = 2;
            "consume-icons" = {
              "on" = " ";
            };
            "random-icons" = {
              "off" = "<span color=\"#f53c3c\"></span> ";
              "on" = " ";
            };
            "repeat-icons" = {
              "on" = " ";
            };
            "single-icons" = {
              "on" = "1 ";
            };
            "state-icons" = {
              "paused" = "";
              "playing" = "";
            };
            "tooltip-format" = "MPD (connected)";
            "tooltip-format-disconnected" = "MPD (disconnected)";
          };
          "privacy" = {
            "icon-spacing" = 4;
            "icon-size" = 14;
            "transition-duration" = 250;
            "modules" = [
              {
                "type" = "screenshare";
                "tooltip" = true;
                "tooltip-icon-size" = 16;
              }
              {
                "type" = "audio-out";
                "tooltip" = true;
                "tooltip-icon-size" = 16;
              }
              {
                "type" = "audio-in";
                "tooltip" = true;
                "tooltip-icon-size" = 16;
              }
            ];
          };
        };
      };
    };
  };
}
